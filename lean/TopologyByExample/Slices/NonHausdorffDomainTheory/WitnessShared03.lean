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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CofiniteReal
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
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact2 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact3 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic16 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact4 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact5 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact6 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact7 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact8 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact9 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact10 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic26 _ _ _ fact7 fact9 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact11 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact12 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact13 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact14 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact15 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact16 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact17 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact18 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact19 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact20 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact21 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact22 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact23 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact24 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact25 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact26 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact27 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic30 _ _ fact26 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact28 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact29 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact30 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ _ fact28 fact29 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact31 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact32 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact31 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact33 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact34 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact30 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact35 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact36 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic48 _ _ fact35 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact37 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact38 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact37 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact39 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact40 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact41 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact42 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact41 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact43 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact39 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact44 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact45 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact44 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact46 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact25 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition47 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h62 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h62
theorem fact48 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h63 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition47
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact49 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact40 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact50 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact51 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact50 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact52 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact53 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact54 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic93 _ _ _ fact52 fact53 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact55 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact29 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact56 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact57 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact58 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact57 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact59 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact60 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact59 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact61 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact62 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic48 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact63 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h84 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition47
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact64 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h87 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition47
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact65 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic74 _ _ fact56 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact66 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h92 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition47
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact67 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact68 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact69 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic9 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact70 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ _ fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact71 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic11 _ _ fact70 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact72 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact73 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition74 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h106 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition75 : Nonempty TopologyByExample.NatUpperSpace := by
  have h108 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h108
theorem fact76 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h107 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h109 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic21 _ _ _ fact73 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact77 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact78 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact77 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact79 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact78 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact80 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact81 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h120 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h121 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic21 _ _ _ fact72 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact82 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact83 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact82 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact84 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact83 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact85 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact86 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact87 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact88 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact89 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact90 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact88 fact89 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact91 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact92 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact87 fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact93 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact86 fact92 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact94 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ fact93 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact95 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact96 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact97 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact98 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact97 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact99 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact98 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact100 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact99 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact101 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact102 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact103 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact104 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact105 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact106 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact107 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact108 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact109 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact110 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact111 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact112 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact113 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact112 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact114 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact110 fact113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact115 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact107 fact114 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact116 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact104 fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact117 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ fact116 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact118 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact119 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact120 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact121 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact122 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact123 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact119 fact122 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact124 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact118 fact123 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact125 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ fact124 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact126 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact127 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h186 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h187 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic29 _ _ _ fact126 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact128 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact127 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact129 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact128 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact130 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact129 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact131 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact132 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ _ fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact133 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact132 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact134 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact135 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h200 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic30 _ _ fact134 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact136 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact135 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact137 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact136 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact138 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact137 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition139 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h207 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition140 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h208 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  let : Nonempty TopologyByExample.NatTopScottSpace := h208
  have h206 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h206
theorem fact141 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h209 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition140
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact142 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact109 fact112 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact143 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact106 fact142 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact144 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact103 fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact145 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ fact144 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact146 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact147 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact146 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact148 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact147 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact149 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact148 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact150 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact151 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h231 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h232 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic31 _ _ _ _ _ fact150 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact152 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact151 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact153 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact152 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact154 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic32 _ _ _ fact153 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact155 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact156 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h243 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic30 _ _ fact155 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact157 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact156 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact158 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact157 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact159 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact158 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact160 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact161 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact162 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h254 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h255 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic21 _ _ _ fact161 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact163 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact162 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact164 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact163 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact165 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact164 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact166 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact167 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact166 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact168 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact169 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact170 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact171 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact172 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact173 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact174 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact169 fact173 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact175 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact67 fact174 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact176 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ fact175 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact177 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h277 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition140
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact178 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h280 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition140
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact179 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h286 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h287 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic31 _ _ _ _ _ fact160 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact180 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact179 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact181 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ _ fact180 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact182 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic12 _ _ fact181 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact183 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h293 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition140
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact184 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact185 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact186 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h299 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h300 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h299
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h299
    let h_countable_bounded := h300
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact187 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact185 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact188 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact189 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h304 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h304
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact190 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact185 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact191 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact192 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact191 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact193 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact194 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact195 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact196 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact197 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact198 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact199 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact200 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h323 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h323
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h323
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact201 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic76 _ _ _ _ fact199 fact184 fact200 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact202 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact203 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h327 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h327
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact204 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic16 _ _ _ fact199 fact203 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact205 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact206 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic33 _ _ _ fact199 fact202 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact207 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact208 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact209 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact210 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ _ fact199 fact184 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact211 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact202 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact212 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact213 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact214 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact215 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact216 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact217 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic26 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact218 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact220 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact221 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact222 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact223 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact224 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact225 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact226 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h370 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h370
  have h371 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h370
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h371
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h370
    let h_infinite := h371
    exact (Infinite.not_finite))
theorem fact227 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact214 fact226 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact228 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact229 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact230 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact231 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic26 _ _ _ fact229 fact230 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact232 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact233 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h384 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h384
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h384
    exact (not_countable))
theorem fact234 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact235 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact234 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact236 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact237 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact238 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact239 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic40 _ _ _ fact221 fact235 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact240 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact238 fact233 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact241 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact242 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact243 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ _ fact242 fact217 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact244 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact224 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact245 : Finite Bool :=
  have h409 : Finite Bool := inferInstance
  let : Finite Bool := h409
  (by
    let X := Bool
    let h_finite := h409
    exact (inferInstance))
theorem fact246 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact247 : TopologyByExample.BSpace Bool :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact248 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact249 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact250 : BaireSpace Bool :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact251 : TopologyByExample.CSpace Bool :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact252 : CompactSpace Bool :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact253 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact254 : PrespectralSpace Bool :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact255 : ¬(Subsingleton Bool) :=
  have h428 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h428
  (by
    let X := Bool
    let h_nontrivial := h428
    exact (not_subsingleton X))
theorem fact256 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact248 fact255 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact257 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact258 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact259 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact260 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact261 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact262 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact263 : T2Space Bool :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact264 : TopologyByExample.KCSpace Bool :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact265 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact266 : RegularSpace Bool :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact267 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact268 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact269 : TopologyByExample.SoberSpace Bool :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact270 : T0Space Bool :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact271 : TopologyByExample.TDSpace Bool :=
  propLogic5 _ _ _ fact270 fact246 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact272 : T1Space Bool :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact273 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact274 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact275 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact276 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact277 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact278 : ¬(TopologyByExample.CSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact279 : ¬(TopologyByExample.BSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MetricFan)))
theorem fact280 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact281 : BaireSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact280 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
theorem fact282 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact283 : T2Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact284 : TopologyByExample.KCSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MetricFan)))
theorem fact285 : TopologyByExample.CoherentSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MetricFan)))
theorem fact286 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact287 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact288 : ¬(PrespectralSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact289 : TopologyByExample.SoberSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MetricFan)))
theorem fact290 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan) :=
  propLogic9 _ _ _ fact289 fact275 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact291 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact292 : T1Space TopologyByExample.MetricFan :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact293 : TopologyByExample.DSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MetricFan)))
theorem fact294 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact295 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact296 : TopologyByExample.TDSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MetricFan)))
theorem fact297 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan) :=
  propLogic10 _ _ _ fact296 fact276 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact298 : T0Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact299 : TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MetricFan)))
theorem fact300 : ¬(LocallyConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
theorem fact301 : ¬(LocallyPathConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact302 : ¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact303 : T2Space TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact304 : T1Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact305 : TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact306 : ¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic10 _ _ _ fact305 fact302 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact307 : ¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact308 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraSparse.EnumeratedLimit)) := not_not_intro TopologyByExample.MisraSparse.EnumeratedLimit.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition309 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h517 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h517
theorem fact310 : ¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  have _h518 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition309
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact311 : TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact312 : TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact313 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countablyParacompactSpace
theorem fact314 : ¬(CountablyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact315 : ¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact316 : TopologyByExample.PSpace TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact317 : ¬(DiscreteTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact318 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic94 _ _ _ _ fact316 fact304 fact317 (fun _ _ _ ↦ «conditional_rule.p-space-weakly-locally-compact-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact319 : ¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact320 : ¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact321 : TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact322 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic9 _ _ _ fact321 fact319 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact323 : ¬(∀ S : Set (Set TopologyByExample.MisraSparse.EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
theorem fact324 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact325 : ¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact326 : TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact327 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact328 : ¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic95 _ _ _ fact303 fact327 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact329 : ¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic96 _ _ _ _ fact316 fact304 fact317 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact330 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact331 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic10 _ _ _ fact305 fact302 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact332 : ¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact333 : T0Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact334 : ¬(T25Space TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_t25Space
theorem fact335 : ¬(TotallySeparatedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact336 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact337 : ¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic6 _ _ _ fact333 fact335 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact338 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact339 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact340 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact341 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact342 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact343 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact344 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact345 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact346 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact347 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact348 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact349 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact350 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact351 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact352 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic40 _ _ _ fact346 fact349 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact353 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic40 _ _ _ fact340 fact347 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact354 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact355 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ _ fact354 fact338 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact356 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact357 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact358 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact359 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact360 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic6 _ _ _ fact354 fact358 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact361 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
theorem fact362 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact363 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
theorem fact364 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact365 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
theorem fact366 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact367 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact368 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact369 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact370 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact369 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact371 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
theorem fact372 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
theorem fact373 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
theorem fact374 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact375 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic10 _ _ _ fact365 fact373 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact376 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
theorem fact377 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
theorem fact378 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic97 _ _ _ _ fact377 fact365 fact371 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact379 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic33 _ _ _ fact377 fact372 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact380 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact381 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic5 _ _ _ fact377 fact361 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact382 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
theorem fact383 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact384 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic1 _ _ fact383 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact385 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic6 _ _ _ fact377 fact384 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact386 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h632 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h632
  (by
    let X := ℕ
    let h_infinite := h632
    exact (inferInstance))
theorem fact387 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h634 : Countable ℕ := inferInstance
  let : Countable ℕ := h634
  have h635 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h635
  (by
    let X := ℕ
    let h_countable := h634
    let h_infinite := h635
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact388 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic57 _ _ _ fact386 fact387 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact389 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact390 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact389 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact391 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact392 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact393 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact394 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact395 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic34 _ _ _ fact392 fact394 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact396 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact397 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact396 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact398 : Countable (CofiniteTopology ℕ) :=
  have h654 : Countable ℕ := inferInstance
  let : Countable ℕ := h654
  (by
    let X := ℕ
    let h_countable := h654
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact399 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h656 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h656
  (by
    let X := ℕ
    let h_infinite := h656
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact400 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic58 _ _ _ _ fact398 fact391 fact399 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition401 : Nonempty (CofiniteTopology ℕ) := by
  have h659 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h659
  have h658 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h659
    exact (inferInstance))
  exact h658
theorem fact402 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h660 : Nonempty (CofiniteTopology ℕ) := condition401
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact403 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact402 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact404 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact395 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact405 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact406 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact405 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact407 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact406 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact408 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact405 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact409 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact408 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact410 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact411 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact412 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact411 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact413 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact398 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact414 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact392 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact415 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact416 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact417 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact418 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact417 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact419 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h692 : Countable ℕ := inferInstance
  let : Countable ℕ := h692
  (by
    let X := ℕ
    let h_countable := h692
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact420 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact419 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact421 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact420 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact422 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h696 : Nonempty (CofiniteTopology ℕ) := condition401
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact423 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact410 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact424 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact425 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact424 fact389 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact426 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact425 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact427 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact419 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact428 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact394 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact429 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact424 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact430 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact431 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact430 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact432 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h717 : Nonempty (CofiniteTopology ℕ) := condition401
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact433 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h720 : Nonempty (CofiniteTopology ℕ) := condition401
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact393 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact435 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h725 : Nonempty (CofiniteTopology ℕ) := condition401
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition436 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h730 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h730
theorem fact437 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h729 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h731 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact3 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact438 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact437 («conditional_rule.open-extension-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact439 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h736 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h737 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact5 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact440 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact439 («conditional_rule.open-extension-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact441 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h742 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h743 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic54 _ _ _ _ _ _ _ fact402 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact442 : ¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact441 («conditional_rule.open-extension-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact443 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h748 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h749 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact4 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact444 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact443 («conditional_rule.open-extension-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact445 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h754 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h755 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic24 _ _ _ _ _ fact11 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact446 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact445 («conditional_rule.open-extension-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact447 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h760 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h761 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact14 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact448 : ¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact447 («conditional_rule.open-extension-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact449 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact392 fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact450 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic14 _ _ fact449 («conditional_rule.open-extension-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact451 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h770 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h771 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact16 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact452 : ¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact451 («conditional_rule.open-extension-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact453 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact420 fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact454 : FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic14 _ _ fact453 («conditional_rule.open-extension-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition455 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h780 : Nonempty (CofiniteTopology ℕ) := condition401
  let : Nonempty (CofiniteTopology ℕ) := h780
  have h781 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h781
  have h779 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h779
theorem fact456 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h782 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition455
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact457 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h786 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h787 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact20 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact457 («conditional_rule.open-extension-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact459 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h792 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h793 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic75 _ _ _ _ _ fact21 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact460 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact459 («conditional_rule.open-extension-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact461 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact419 fact17 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact462 : SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic14 _ _ fact461 («conditional_rule.open-extension-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact463 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h802 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h803 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic21 _ _ _ fact394 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact464 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact463 («conditional_rule.open-extension-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact465 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact424 fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact466 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic14 _ _ fact465 («conditional_rule.open-extension-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact467 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact430 fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact468 : T0Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic14 _ _ fact467 («conditional_rule.open-extension-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact469 : ¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h815 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition455
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact470 : ¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h818 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition455
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact471 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h822 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h823 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic31 _ _ _ _ _ fact393 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic12 _ _ fact471 («conditional_rule.open-extension-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact473 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h827 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition455
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact474 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact475 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact476 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact477 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic39 _ _ _ _ fact474 fact475 fact476 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact478 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact479 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact480 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact481 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact482 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic40 _ _ _ fact479 fact481 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact483 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact482 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact484 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic26 _ _ _ fact480 fact483 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact485 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact486 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact487 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact488 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact489 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact476 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact490 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact475 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact491 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact492 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact491 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact493 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact494 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic0 _ _ fact493 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact495 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact496 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic40 _ _ _ fact479 fact481 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact497 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact498 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact497 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact499 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic6 _ _ _ fact474 fact498 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact500 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact501 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h866 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h867 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact500 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact502 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h870 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h871 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact73 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact503 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact504 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h874 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h875 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic54 _ _ _ _ _ _ _ fact503 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact505 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h878 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h879 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact72 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact506 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact88 fact85 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact507 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact508 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact509 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact510 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact508 fact509 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact511 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact512 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact108 fact511 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact513 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact110 fact104 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact514 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact120 fact118 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact515 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h900 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic30 _ _ fact134 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact516 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact109 fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact517 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h905 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic30 _ _ fact155 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact518 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h908 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h909 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic29 _ _ _ fact68 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact519 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact171 fact67 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition520 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h915 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h916 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h915
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h916
  have h914 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h915
    let h_nonempty := h916
    exact (inferInstance))
  exact h914
theorem fact521 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h917 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h918 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic29 _ _ _ fact69 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact522 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact523 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact522 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact524 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact523 fact101 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact525 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h927 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h927
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact526 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact527 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic40 _ _ _ fact102 fact526 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact528 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact527 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact529 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have _h932 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h933 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic68 _ _ _ _ _ _ _ fact525 fact103 fact528 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact530 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact531 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact530 fact102 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact532 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact533 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact532 fact85 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact534 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ fact533 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
theorem fact535 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h945 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h945
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact536 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact535 fact509 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact537 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact538 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact537 fact511 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact539 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact522 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact540 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact539 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact541 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact540 fact104 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact542 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h960 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h960
  have h961 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h960
    let h_countable_bounded := h961
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact543 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact542 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact544 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h963 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h964 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact543 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact545 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact546 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h967 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h968 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact545 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact548 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact547 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact549 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h973 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h974 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact548 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact550 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact522 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact551 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic41 _ _ _ fact118 fact102 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact552 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact551 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact553 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact550 fact552 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact554 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact555 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ _ fact554 fact545 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact556 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact555 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact557 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h990 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h991 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic55 _ _ _ fact556 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact558 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact539 fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact559 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h996 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h997 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic31 _ _ _ _ _ fact547 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact560 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact542 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact561 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1002 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic30 _ _ fact560 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact562 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact555 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact563 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1007 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h1008 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact562 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact564 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1011 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h1012 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic29 _ _ _ fact68 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact565 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact554 fact67 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact566 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact567 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1019 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h1020 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact566 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact568 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact566 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact569 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1025 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h1026 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact568 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact570 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1029 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h1030 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic31 _ _ _ _ _ fact555 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact571 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact572 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact573 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact572 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact574 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact560 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact575 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ _ fact573 fact574 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact576 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact577 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1044 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition520
  have _h1045 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic21 _ _ _ fact576 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact578 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact579 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact578 fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact580 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact408 fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact581 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact411 fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact582 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1055 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h1056 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic89 _ _ _ fact19 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact583 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact410 fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact584 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact391 fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact585 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1063 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h1064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact24 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact586 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1067 : Nonempty (CofiniteTopology ℕ) := condition401
  have _h1068 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact1 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition587 : Nonempty (CofiniteTopology ℝ) := by
  have h1072 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1073 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1072
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1073
  have h1074 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1072
    let h_uncountable := h1073
    exact (inferInstance))
  let : Infinite ℝ := h1074
  have h1071 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1072
    let h_uncountable := h1073
    let h_infinite := h1074
    exact (inferInstance))
  exact h1071
theorem fact588 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1075 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1076 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact3 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact589 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1079 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact5 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact590 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact591 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1083 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1084 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic68 _ _ _ _ _ _ _ fact590 fact7 fact9 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact592 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1087 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1088 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact4 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact593 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1091 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1092 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic24 _ _ _ _ _ fact11 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact594 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact595 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact594 fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact596 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact597 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact596 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact598 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact597 fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact599 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact597 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact600 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact599 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact601 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact600 fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact602 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1108 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1109 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact14 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact603 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact604 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact603 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact605 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact604 fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact606 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1117 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1118 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact16 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact607 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1122 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1123 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1122
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1123
  (by
    let X := ℝ
    let h_continuum := h1122
    let h_uncountable := h1123
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact608 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1124 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic30 _ _ fact607 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact609 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1127 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1128 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic89 _ _ _ fact19 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact610 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact599 fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact611 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1133 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1134 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact20 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact612 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1137 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1138 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic75 _ _ _ _ _ fact21 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact613 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact614 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1143 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic30 _ _ fact613 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact615 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact616 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact617 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1148 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1149 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic21 _ _ _ fact616 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact618 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact603 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact619 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact618 fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact620 : T0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact603 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact621 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact620 fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact622 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact603 fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact623 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1162 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1163 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact24 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact624 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1166 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic31 _ _ _ _ _ fact615 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact625 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1170 : Nonempty (CofiniteTopology ℝ) := condition587
  have _h1171 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic29 _ _ _ fact1 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact626 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact627 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact626 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition628 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1177 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1177
theorem fact629 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1176 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1178 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic29 _ _ _ fact627 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact630 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact631 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact630 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact632 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1183 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1184 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic29 _ _ _ fact631 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact633 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact634 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1187 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1188 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic54 _ _ _ _ _ _ _ fact633 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact635 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1191 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1192 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic29 _ _ _ fact630 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact636 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact637 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact89 fact636 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact638 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact637 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact639 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact640 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact636 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact641 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact639 fact640 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact642 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact643 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact636 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact644 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact642 fact643 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact645 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact646 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact645 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact647 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact113 fact646 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact648 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact649 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1217 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1218 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic29 _ _ _ fact648 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact650 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1221 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1222 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic21 _ _ _ fact126 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact651 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact652 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1225 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1226 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic21 _ _ _ fact651 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact653 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1229 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic30 _ _ fact626 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact654 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic10 _ _ _ fact89 fact651 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact655 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1234 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1235 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic55 _ _ _ fact654 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact656 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact112 fact645 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact657 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact658 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1240 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1241 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic75 _ _ _ _ _ fact657 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact659 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact626 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact660 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1246 : Nonempty TopologyByExample.NatUpperSpace := condition75
  propLogic30 _ _ fact659 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact661 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic33 _ _ _ fact172 fact126 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact662 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact661 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact663 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1253 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1254 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic21 _ _ _ fact662 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact664 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact665 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1257 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1258 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic29 _ _ _ fact664 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact666 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact667 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact172 fact666 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact668 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact669 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1263 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1264 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic21 _ _ _ fact668 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact670 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact668 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact671 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1269 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1270 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic21 _ _ _ fact670 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact672 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1273 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1274 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic31 _ _ _ _ _ fact661 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact673 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact670 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact674 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic6 _ _ _ fact172 fact673 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact675 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1281 : Nonempty TopologyByExample.NatUpperSpace := condition75
  have _h1282 : Nonempty TopologyByExample.SpecRealSpace := condition628
  propLogic21 _ _ _ fact674 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact676 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact677 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact678 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact679 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic39 _ _ _ _ fact676 fact677 fact678 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition680 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1287 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition681 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h1289 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h1289
theorem fact682 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h1288 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1290 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition681
  propLogic29 _ _ _ fact679 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact683 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact684 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ fact683 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact685 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h1295 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1296 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition681
  propLogic29 _ _ _ fact684 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact686 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact687 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact686 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact688 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact689 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact688 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact690 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact691 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic40 _ _ _ fact688 fact690 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact692 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact691 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact693 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h1307 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1308 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition681
  propLogic68 _ _ _ _ _ _ _ fact687 fact689 fact692 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact694 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact695 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact696 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact695 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact697 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic26 _ _ _ fact696 fact688 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact698 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact699 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h1317 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1318 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition681
  propLogic69 _ _ _ _ _ fact698 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact700 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact701 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact702 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic26 _ _ _ fact700 fact701 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact703 : ¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h1323 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1324 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition681
  propLogic29 _ _ _ fact683 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact704 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact705 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact704 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact706 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact689 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact707 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic26 _ _ _ fact705 fact706 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact708 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact709 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic26 _ _ _ fact708 fact690 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact710 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact711 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact677 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact712 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic26 _ _ _ fact710 fact711 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact713 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic26 _ _ _ fact704 fact689 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact714 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact698 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact715 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h1347 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1348 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition681
  propLogic21 _ _ _ fact714 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact716 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic40 _ _ _ fact697 fact709 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact717 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact718 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h1353 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1354 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition681
  propLogic29 _ _ _ fact717 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact719 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact686 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact720 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic26 _ _ _ fact719 fact676 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition721 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1361 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1361
theorem fact722 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1362 : Nonempty TopologyByExample.TwoLimitSequence := condition721
  have _h1363 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic22 _ _ _ fact69 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact723 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact724 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact723 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact725 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact726 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact725 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact727 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic16 _ _ _ fact723 fact726 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact728 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact724 fact727 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact729 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact728 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact730 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1376 : Nonempty TopologyByExample.TwoLimitSequence := condition721
  have _h1377 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic25 _ _ _ fact729 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact731 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact732 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact731 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact733 : BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1382 : Nonempty TopologyByExample.TwoLimitSequence := condition721
  have _h1383 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic60 _ _ _ _ _ _ _ fact732 fact103 fact528 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact734 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1386 : Nonempty TopologyByExample.TwoLimitSequence := condition721
  have _h1387 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic25 _ _ _ fact728 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact735 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact736 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1390 : Nonempty TopologyByExample.TwoLimitSequence := condition721
  have _h1391 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic64 _ _ _ _ _ fact735 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact737 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact738 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact737 fact511 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact739 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact740 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact739 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact741 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact740 fact104 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact742 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact743 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic43 _ _ _ fact742 fact731 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact744 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact743 fact118 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact745 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact723 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact746 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact745 fact526 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact747 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact742 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact748 : FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact747 fact552 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact749 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact739 fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact750 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact724 fact727 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact751 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1418 : Nonempty TopologyByExample.TwoLimitSequence := condition721
  have _h1419 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic63 _ _ _ _ _ fact750 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact752 : SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact742 fact551 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact753 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact754 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact753 fact527 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact755 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1426 : Nonempty TopologyByExample.TwoLimitSequence := condition721
  have _h1427 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic22 _ _ _ fact68 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact756 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact723 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact757 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact756 fact67 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact758 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact754 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
theorem fact759 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact760 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact761 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact760 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact762 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic0 _ _ fact761 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact763 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic0 _ _ fact761 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact764 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic0 _ _ fact763 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact765 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic4 _ _ fact759 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact766 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic4 _ _ fact765 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact767 : Countable ℚ := inferInstance
theorem fact768 : SigmaCompactSpace ℚ :=
  propLogic4 _ _ fact767 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact769 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact770 : T2Space ℚ :=
  propLogic4 _ _ fact769 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact771 : ¬(BaireSpace ℚ) :=
  propLogic90 _ _ _ _ _ fact766 fact768 fact770 fact761 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact772 : TopologyByExample.KCSpace ℚ :=
  propLogic3 _ _ fact770 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact773 : TopologyByExample.CoherentSpace ℚ :=
  propLogic3 _ _ fact772 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact774 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ fact760 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact775 : ¬(PrespectralSpace ℚ) :=
  propLogic0 _ _ fact761 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact776 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact777 : ParacompactSpace ℚ :=
  propLogic4 _ _ fact769 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact778 : NormalSpace ℚ :=
  propLogic26 _ _ _ fact777 fact770 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact779 : RegularSpace ℚ :=
  propLogic4 _ _ fact769 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact780 : R0Space ℚ :=
  propLogic3 _ _ fact779 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact781 : CompletelyRegularSpace ℚ :=
  propLogic26 _ _ _ fact778 fact780 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact782 : TopologyByExample.SoberSpace ℚ :=
  propLogic3 _ _ fact770 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact783 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic9 _ _ _ fact782 fact761 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact784 : T1Space ℚ :=
  propLogic3 _ _ fact770 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact785 : TopologyByExample.DSpace ℚ :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact786 : ¬(Finite ℚ) :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact787 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact769 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact788 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic1 _ _ fact774 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact789 : TopologyByExample.TDSpace ℚ :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact790 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic10 _ _ _ fact789 fact762 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℚ)))
theorem fact791 : SecondCountableTopology ℚ :=
  propLogic40 _ _ _ fact767 fact787 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact792 : T0Space ℚ :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact793 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact794 : ZeroDimensionalSpace ℚ :=
  propLogic41 _ _ _ fact767 fact781 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact795 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact796 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact795 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact797 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact796 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact798 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact799 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact800 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1502 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1502
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact801 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact798 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact802 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact801 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact803 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact804 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic15 _ _ _ _ fact803 fact798 fact796 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact805 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h1511 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h1511
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact806 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact807 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact808 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic16 _ _ _ fact807 fact805 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact809 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1518 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h1518
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact810 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact811 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact812 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact811 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact813 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact795 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact814 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ _ fact803 fact801 fact795 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact815 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact814 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact816 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact798 fact797 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact817 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact812 fact806 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact818 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic57 _ _ _ fact803 fact817 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact819 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact501 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact820 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact502 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact821 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact822 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact188 fact507 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact823 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact189 fact510 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact824 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact198 fact513 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact825 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact201 fact514 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact826 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact202 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact827 : ¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact204 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact828 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact515 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact829 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact197 fact516 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact830 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact193 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact831 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact208 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact832 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact517 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact833 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact209 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact834 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact518 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact835 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact199 fact519 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact836 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact206 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact837 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact838 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact839 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic9 _ _ _ fact837 fact838 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact840 : ¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact839 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact841 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact842 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact841 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact843 : ¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact842 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact844 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact845 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic27 _ _ _ fact220 fact844 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact846 : ¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact841 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact847 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact227 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact848 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact849 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact848 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact850 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact849 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact851 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact850 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact852 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic27 _ _ _ fact232 fact851 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact853 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact233 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact854 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact226 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact855 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact856 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact855 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact857 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic27 _ _ _ fact236 fact856 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact858 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact859 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic10 _ _ _ fact848 fact858 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact860 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact859 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact861 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic27 _ _ _ fact231 fact850 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact862 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact237 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact863 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact864 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic27 _ _ _ fact239 fact863 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact865 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact240 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact866 : ¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact838 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact867 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic27 _ _ _ fact242 fact837 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact868 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact838 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact869 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact868 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact870 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact868 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact871 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact870 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact872 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact870 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact873 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic6 _ _ _ fact837 fact872 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact874 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact873 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact875 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact876 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1635 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1634 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact875 h1635
    exact h1634
theorem fact877 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact876 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact878 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact879 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact878 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact880 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic0 _ _ fact879 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact881 : ¬(AlexandrovDiscrete TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact877 fact880 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact882 : ¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact881 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact883 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact876 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact884 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact885 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact884 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact886 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic0 _ _ fact878 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact887 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic53 _ _ _ fact885 fact886 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact888 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ _ fact883 fact887 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact889 : ¬(TopologyByExample.BSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact888 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LongRay)))
theorem fact890 : ¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact889 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact891 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact877 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact892 : ¬(TopologyByExample.CSpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact891 fact881 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact893 : ¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact892 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition894 : Nonempty TopologyByExample.RealScottSpace := by
  have h1665 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1665
theorem fact895 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1666 : Nonempty TopologyByExample.RealScottSpace := condition894
  have _h1667 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic61 _ _ _ _ _ fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact896 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic22 _ _ _ fact895 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact897 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact898 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact897 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact899 : ¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact888 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact900 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact901 : RegularSpace TopologyByExample.LongRay :=
  propLogic26 _ _ _ fact876 fact900 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact902 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic26 _ _ _ fact901 fact900 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact903 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact902 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact904 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact905 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact904 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact906 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact905 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact907 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic43 _ _ _ fact906 fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact908 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic27 _ _ _ fact903 fact907 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact909 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact910 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact909 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact911 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic0 _ _ fact910 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact912 : ¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact911 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact913 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact914 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1696 : Nonempty TopologyByExample.RealScottSpace := condition894
  have _h1697 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic25 _ _ _ fact913 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact915 : ¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic22 _ _ _ fact914 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact916 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic1 _ _ fact897 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact917 : ¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact916 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact918 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact919 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact920 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact919 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact921 : FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic43 _ _ _ fact920 fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact922 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic27 _ _ _ fact918 fact921 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact923 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic43 _ _ _ fact905 fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact924 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic27 _ _ _ fact902 fact923 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact925 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact897 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact926 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact925 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact927 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay) :=
  propLogic10 _ _ _ fact891 fact881 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact928 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact927 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact929 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic0 _ _ fact910 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact930 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ _ fact929 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact931 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact932 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic33 _ _ _ fact931 fact913 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact933 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact934 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1732 : Nonempty TopologyByExample.RealScottSpace := condition894
  have _h1733 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic25 _ _ _ fact933 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact935 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic22 _ _ _ fact934 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact936 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact937 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1738 : Nonempty TopologyByExample.RealScottSpace := condition894
  have _h1739 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic25 _ _ _ fact936 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact938 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic22 _ _ _ fact937 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact939 : T0Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact877 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact940 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic43 _ _ _ fact931 fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact941 : T0Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic27 _ _ _ fact939 fact940 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact942 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1750 : Nonempty TopologyByExample.RealScottSpace := condition894
  have _h1751 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition436
  propLogic63 _ _ _ _ _ fact932 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact943 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic22 _ _ _ fact942 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact944 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic21 _ _ _ fact69 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact945 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact946 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact101 fact945 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact947 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact633 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact948 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact945 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact949 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact102 fact948 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact950 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact951 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact86 fact950 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact952 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact509 fact639 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact953 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact511 fact642 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact954 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact104 fact113 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact955 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact118 fact121 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact956 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact126 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact957 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact958 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact552 fact957 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact959 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic10 _ _ _ fact85 fact131 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact960 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic21 _ _ _ fact959 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact961 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact103 fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact962 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic40 _ _ _ fact102 fact526 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact963 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact964 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact962 fact963 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact965 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic40 _ _ _ fact121 fact957 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact966 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact551 fact965 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact967 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact662 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact968 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic21 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact969 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic66 _ _ _ fact67 fact172 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact970 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact971 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic21 _ _ _ fact970 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact972 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact970 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact973 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic21 _ _ _ fact972 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact974 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact661 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact975 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact972 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact976 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic6 _ _ _ fact67 fact975 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact977 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic21 _ _ _ fact976 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact978 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact979 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition980 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1824 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition981 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1826
theorem fact982 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1825 : Nonempty TopologyByExample.KhalimskyLine := condition980
  have _h1827 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic68 _ _ _ _ _ _ _ fact979 fact344 fact359 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact983 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact978 fact982 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact984 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1832 : Nonempty TopologyByExample.KhalimskyLine := condition980
  have _h1833 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic24 _ _ _ _ _ fact341 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact985 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic23 _ _ _ fact984 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact986 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1838 : Nonempty TopologyByExample.KhalimskyLine := condition980
  have _h1839 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic21 _ _ _ fact97 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact987 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic23 _ _ _ fact986 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact988 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact989 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact990 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact991 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact990 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact992 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact991 fact343 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact993 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact989 fact992 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact994 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact995 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact996 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact997 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact107 fact345 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact998 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact996 fact997 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact999 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1000 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact119 fact346 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1001 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact999 fact1000 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1002 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1003 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1002 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1004 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1005 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1004 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1006 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1007 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1008 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact1007 fact349 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1009 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact1006 fact1008 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1010 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic10 _ _ _ fact988 fact1004 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1011 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1010 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1012 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact106 fact344 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1013 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact995 fact1012 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1014 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1886 : Nonempty TopologyByExample.KhalimskyLine := condition980
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic21 _ _ _ fact146 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1015 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic23 _ _ _ fact1014 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1016 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1017 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact990 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1018 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact1017 fact340 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1019 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1020 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact1019 fact347 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1021 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic40 _ _ _ fact1018 fact1020 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1022 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact1016 fact1021 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1023 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic40 _ _ _ fact999 fact1006 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1024 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic40 _ _ _ fact119 fact1007 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1025 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact1024 fact352 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1026 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact1023 fact1025 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1027 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1028 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic33 _ _ _ fact1027 fact1002 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1029 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1028 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1030 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1029 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1031 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact169 fact354 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1032 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic28 _ _ _ fact1027 fact1031 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1033 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1034 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1033 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1035 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1033 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1036 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1035 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1037 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1028 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1038 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1035 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1039 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic6 _ _ _ fact1027 fact1038 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1040 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1039 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1041 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1934 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1935 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic60 _ _ _ _ _ _ _ fact687 fact103 fact528 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1042 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact978 fact1041 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1043 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1940 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1941 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic64 _ _ _ _ _ fact698 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1044 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact1043 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1045 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1046 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact1045 fact118 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1047 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact999 fact1046 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1048 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact1002 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1049 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact710 fact552 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1050 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact1006 fact1049 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1051 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact1010 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1052 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact1045 fact710 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1053 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact1052 fact551 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1054 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact1023 fact1053 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1055 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact1029 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1056 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1966 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1967 : Nonempty TopologyByExample.NatTopScottSpace := condition139
  propLogic22 _ _ _ fact68 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1057 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact1056 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1058 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic43 _ _ _ fact719 fact67 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1059 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic27 _ _ _ fact1027 fact1058 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1060 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact1033 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1061 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact1035 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1062 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact1028 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1063 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ _ fact1039 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1064 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h1985 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h1985
theorem fact1065 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1984 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1986 : Nonempty TopologyByExample.PowerNatScottSpace := condition1064
  propLogic29 _ _ _ fact477 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1066 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic23 _ _ _ fact1065 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1067 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic20 _ _ _ fact842 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1068 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  have _h1993 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h1994 : Nonempty TopologyByExample.PowerNatScottSpace := condition1064
  propLogic68 _ _ _ _ _ _ _ fact687 fact480 fact483 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1069 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact844 fact1068 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1070 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic20 _ _ _ fact841 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1071 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h2001 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h2002 : Nonempty TopologyByExample.PowerNatScottSpace := condition1064
  propLogic69 _ _ _ _ _ fact698 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1072 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic23 _ _ _ fact1071 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1073 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact695 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1074 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact1073 fact487 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1075 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact849 fact1074 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1076 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact705 fact488 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1077 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact851 fact1076 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1078 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h2017 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h2018 : Nonempty TopologyByExample.PowerNatScottSpace := condition1064
  propLogic29 _ _ _ fact476 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1079 : ¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic23 _ _ _ fact1078 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1080 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1081 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact708 fact481 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1082 : TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact1080 fact1081 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1083 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact710 fact490 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1084 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact856 fact1083 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1085 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact704 fact480 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1086 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact850 fact1085 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1087 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact696 fact479 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1088 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic40 _ _ _ fact1087 fact1081 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1089 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact863 fact1088 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1090 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact1052 fact475 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1091 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact855 fact1090 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1092 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1093 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic40 _ _ _ fact696 fact708 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1094 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact1093 fact482 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1095 : TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact1092 fact1094 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1096 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h2051 : Nonempty TopologyByExample.PosetTwoZeros := condition680
  have _h2052 : Nonempty TopologyByExample.PowerNatScottSpace := condition1064
  propLogic29 _ _ _ fact491 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1097 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic23 _ _ _ fact1096 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1098 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic26 _ _ _ fact719 fact474 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1099 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact837 fact1098 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1100 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1092 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1101 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic4 _ _ fact1094 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1102 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic28 _ _ _ fact1100 fact1101 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact1103 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
theorem fact1104 : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1105 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
theorem fact1106 : T2Space TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1105 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
theorem fact1107 : T1Space TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1106 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
theorem fact1108 : TopologyByExample.TDSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ThomasPlank)))
theorem fact1109 : ¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank) :=
  propLogic10 _ _ _ fact1108 fact1104 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact1110 : ¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact1109 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact1111 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.scatteredSpace
theorem fact1112 : BaireSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1111 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ThomasPlank)))
theorem fact1113 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
theorem fact1114 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact1113 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1115 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1116 : TotallyDisconnectedSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1105 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ThomasPlank)))
theorem fact1117 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
theorem fact1118 : ZeroDimensionalSpace TopologyByExample.ThomasPlank :=
  propLogic42 _ _ _ _ fact1106 fact1116 fact1117 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
theorem fact1119 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic26 _ _ _ fact1106 fact1117 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ThomasPlank)))
theorem fact1120 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic26 _ _ _ fact1119 fact1117 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1121 : PrespectralSpace TopologyByExample.ThomasPlank :=
  propLogic43 _ _ _ fact1118 fact1120 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
theorem fact1122 : TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1120 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1123 : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ThomasPlank.not_countableChainCondition
theorem fact1124 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact1123 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ThomasPlank)))
theorem fact1125 : ¬(Countable TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact1124 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1126 : TopologyByExample.DSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact1127 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank) :=
  propLogic10 _ _ _ fact1108 fact1104 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact1128 : ¬(SecondCountableTopology TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact1103 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1129 : TopologyByExample.SoberSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1106 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ThomasPlank)))
theorem fact1130 : T0Space TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact1111 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThomasPlank)))
theorem fact1131 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1132 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact1131 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1133 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1134 : RegularSpace Circle :=
  propLogic4 _ _ fact1133 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1135 : BaireSpace Circle :=
  propLogic26 _ _ _ fact1132 fact1134 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact1136 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1137 : LocallyCompactSpace Circle :=
  propLogic41 _ _ _ fact1136 fact1131 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact1138 : T2Space Circle :=
  propLogic4 _ _ fact1133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1139 : TopologyByExample.KCSpace Circle :=
  propLogic3 _ _ fact1138 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact1140 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1141 : Nonempty Circle := by
  have h2124 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h2124
theorem fact1142 : BaireSpace (Circle × Circle) :=
  have _h2125 : Nonempty Circle := condition1141
  have _h2126 : Nonempty Circle := condition1141
  propLogic86 _ _ _ _ _ fact1135 fact1137 fact1140 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1143 : T2Space (Circle × Circle) :=
  propLogic87 _ _ fact1138 fact1138 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1144 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic3 _ _ fact1143 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1145 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic3 _ _ fact1144 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1146 : CompactSpace (Circle × Circle) :=
  propLogic87 _ _ fact1131 fact1131 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1147 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1148 : ¬(DiscreteTopology Circle) :=
  propLogic0 _ _ fact1147 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1149 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1150 : ¬(Countable Circle) :=
  propLogic83 _ _ _ fact1148 fact1149 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact1151 : ¬(Countable (Circle × Circle)) :=
  have _h2141 : Nonempty Circle := condition1141
  have _h2142 : Nonempty Circle := condition1141
  propLogic85 _ _ fact1150 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1152 : T1Space Circle :=
  propLogic3 _ _ fact1138 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1153 : TopologyByExample.DSpace Circle :=
  propLogic3 _ _ fact1152 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact1154 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic87 _ _ fact1153 fact1153 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1155 : TopologyByExample.SoberSpace Circle :=
  propLogic3 _ _ fact1138 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact1156 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic87 _ _ fact1155 fact1155 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1157 : TopologyByExample.TDSpace Circle :=
  propLogic3 _ _ fact1152 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact1158 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic87 _ _ fact1157 fact1157 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1159 : TopologicalSpace.SeparableSpace Circle :=
  propLogic41 _ _ _ fact1136 fact1131 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1160 : T0Space Circle :=
  propLogic41 _ _ _ fact1159 fact1149 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1161 : T0Space (Circle × Circle) :=
  propLogic87 _ _ fact1160 fact1160 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1162 : T1Space (Circle × Circle) :=
  propLogic87 _ _ fact1152 fact1152 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1163 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic4 _ _ fact1156 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Circle × Circle)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
