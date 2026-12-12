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
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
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
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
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
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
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
theorem fact0 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1 : T2Space Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact2 : T1Space Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact3 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact4 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact5 : ¬(AlexandrovDiscrete Circle) :=
  propLogic3 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact6 : TopologyByExample.KCSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact7 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact8 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic4 _ _ _ _ _ fact7 fact1 fact0 fact3 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact9 : ¬(PrespectralSpace Circle) :=
  propLogic5 _ _ _ fact6 fact8 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact10 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact11 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact12 : RegularSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact13 : BaireSpace Circle :=
  propLogic6 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact14 : TopologyByExample.TDSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact15 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic7 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact16 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact17 : LocallyCompactSpace Circle :=
  propLogic8 _ _ _ fact16 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact18 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact20 : ¬(Countable Circle) :=
  propLogic9 _ _ _ fact4 fact19 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact21 : TopologyByExample.DSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact22 : FirstCountableTopology Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact23 : TopologicalSpace.SeparableSpace Circle :=
  propLogic8 _ _ _ fact16 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact24 : T0Space Circle :=
  propLogic8 _ _ _ fact23 fact19 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact25 : SecondCountableTopology Circle :=
  propLogic10 _ _ _ fact0 fact23 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact26 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic11 _ _ _ _ fact24 fact25 fact20 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (Circle)))
theorem fact27 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic7 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact28 : TopologyByExample.SoberSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact29 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact30 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact31 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact32 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact33 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact34 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic13 _ _ fact30 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact35 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact36 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact37 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact36 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact38 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact39 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact35 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact40 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact41 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic16 _ _ fact40 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact42 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact43 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact42 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact44 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact45 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic13 _ _ fact44 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact46 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact47 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact46 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact48 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact44 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact49 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact50 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact49 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact51 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact30 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition52 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h84 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h84
theorem fact53 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h85 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition52
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact54 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact45 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact55 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic13 _ _ fact42 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact56 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact55 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact57 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact58 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact59 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic18 _ _ _ fact57 fact58 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact60 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact34 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact61 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact62 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact63 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact62 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact64 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact65 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact64 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact66 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact67 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic16 _ _ fact66 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact68 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h106 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition52
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact69 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h109 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition52
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact70 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic14 _ _ fact61 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact71 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h114 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition52
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact72 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact73 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition74 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h121 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition75 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h123 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h123
theorem fact76 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h122 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h124 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact73 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact77 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact78 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact77 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact79 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact80 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact81 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h133 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h134 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact80 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact82 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact83 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact82 («conditional_rule.closed-extension-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact84 : BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact85 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h143 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h144 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact79 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact86 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact87 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact86 («conditional_rule.closed-extension-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact88 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact89 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact90 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact91 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact92 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact93 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact88 fact92 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact94 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ fact93 («conditional_rule.closed-extension-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact95 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h159 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h159
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact96 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact97 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact98 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact99 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact95 fact98 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact100 : CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ fact99 («conditional_rule.closed-extension-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact101 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact102 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact103 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact104 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact105 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact106 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact107 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact108 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact109 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact110 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact111 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact106 fact110 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact112 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact103 fact111 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact113 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ fact112 («conditional_rule.closed-extension-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact114 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact115 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h194 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h194
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h194
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact116 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic25 _ _ _ _ fact114 fact101 fact115 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact117 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact118 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact119 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact120 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact116 fact119 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact121 : Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ fact120 («conditional_rule.closed-extension-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact122 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact123 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact122 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact124 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact123 («conditional_rule.closed-extension-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact125 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h208 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h208
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact126 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact114 fact125 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact127 : ¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact126 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact128 : ¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact127 («conditional_rule.closed-extension-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact129 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h215 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic12 _ _ fact72 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact130 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact129 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact131 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact130 («conditional_rule.closed-extension-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition132 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h222 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h223 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h222
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h223
  have h221 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h222
    let h_nonempty := h223
    exact (inferInstance))
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition133 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := by
  have h224 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition132
  let : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := h224
  have h220 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h220
theorem fact134 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h225 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition133
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact135 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact105 fact109 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact136 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact102 fact135 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact137 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ fact136 («conditional_rule.closed-extension-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact139 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact138 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact141 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact142 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact141 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact143 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic27 _ _ _ fact142 («conditional_rule.closed-extension-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact144 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic13 _ _ fact72 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact145 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h246 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic12 _ _ fact144 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact146 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact145 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact147 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact146 («conditional_rule.closed-extension-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact148 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ fact114 fact122 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact149 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact150 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact149 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact151 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact150 («conditional_rule.closed-extension-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact152 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact153 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h262 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic29 _ _ _ fact152 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact154 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact153 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact155 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact154 («conditional_rule.closed-extension-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact156 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact157 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact158 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact159 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact157 fact158 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact160 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact114 fact159 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact161 : T0Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ fact160 («conditional_rule.closed-extension-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact162 : ¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h275 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition133
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact163 : ¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h278 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition133
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact164 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact148 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic22 _ _ fact164 («conditional_rule.closed-extension-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact166 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h285 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition133
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition167 : Nonempty TopologyByExample.NatUpperSpace := by
  have h291 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h291
theorem fact168 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h290 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h292 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact73 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact169 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact168 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact170 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic21 _ _ fact169 («conditional_rule.closed-extension-alexandrov-reflection» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact171 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h300 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact80 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact172 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact171 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact173 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact172 («conditional_rule.closed-extension-b-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact174 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact175 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h309 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h310 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact79 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact176 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact175 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact177 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact176 («conditional_rule.closed-extension-c-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact178 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition179 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h317 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h317
theorem fact180 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h318 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  have _h319 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic30 _ _ _ _ _ fact178 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact181 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact180 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact182 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact181 («conditional_rule.closed-extension-coherent» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact183 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact184 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact183 fact97 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact185 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact186 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact187 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact96 fact186 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact188 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact184 fact187 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact189 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ fact188 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact190 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact191 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact192 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact193 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact192 fact110 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact194 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact195 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact196 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact197 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact106 fact196 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact198 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact193 fact197 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact199 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ fact198 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact200 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact201 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact200 fact118 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact202 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact203 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact117 fact202 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact204 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact201 fact203 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact205 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ fact204 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact206 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact207 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h360 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h361 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic29 _ _ _ fact206 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact208 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact207 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact209 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact208 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact210 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact211 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h368 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h369 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact210 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact212 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact211 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact213 : ¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact212 («conditional_rule.closed-extension-finite» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact214 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h376 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic12 _ _ fact72 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact215 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact214 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact216 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact215 («conditional_rule.closed-extension-first-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition217 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h383 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  let : Nonempty TopologyByExample.PosetTwoZeros := h383
  have h384 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  let : Nonempty TopologyByExample.NatTopScottSpace := h384
  have h382 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition218 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h385 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition217
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h385
  have h381 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h381
theorem fact219 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h386 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact220 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact191 fact109 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact221 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact105 fact195 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact222 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact220 fact221 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact223 : LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ fact222 («conditional_rule.closed-extension-locally-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact224 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic13 _ _ fact178 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact225 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h401 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  have _h402 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic26 _ _ _ fact224 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact226 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact225 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact227 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact226 («conditional_rule.closed-extension-noetherian» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact228 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact229 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h409 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h410 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic32 _ _ _ _ _ fact228 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact230 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact229 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact231 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact230 («conditional_rule.closed-extension-scott» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact232 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h417 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic12 _ _ fact144 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact233 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact232 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact234 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact233 («conditional_rule.closed-extension-second-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact235 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact236 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact237 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h426 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h427 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact236 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact238 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact237 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact239 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact238 («conditional_rule.closed-extension-sober» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact240 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h434 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  have _h435 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic20 _ _ _ fact152 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact241 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact240 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact242 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact241 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact243 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact244 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact245 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact244 fact158 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact246 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact247 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact157 fact246 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact248 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact245 fact247 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact249 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ fact248 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact250 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h450 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact251 : ¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h453 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact252 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h458 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h459 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic32 _ _ _ _ _ fact235 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact253 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact252 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact254 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic22 _ _ fact253 («conditional_rule.closed-extension-well-filtered» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact255 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h464 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition218
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact256 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact257 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact258 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact259 : AlexandrovDiscrete ℕ :=
  propLogic6 _ _ _ fact257 fact258 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact260 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact261 : BaireSpace ℕ :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact262 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact263 : T2Space ℕ :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact264 : TopologyByExample.KCSpace ℕ :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact265 : TopologyByExample.CoherentSpace ℕ :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact266 : ¬(Finite ℕ) :=
  have h487 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h487
  (by
    let X := ℕ
    let h_infinite := h487
    exact (Infinite.not_finite))
theorem fact267 : ¬(CompactSpace ℕ) :=
  propLogic5 _ _ _ fact256 fact266 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact268 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact269 : LocallyCompactSpace ℕ :=
  propLogic33 _ _ _ fact257 fact268 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact270 : PrespectralSpace ℕ :=
  propLogic31 _ _ _ fact258 fact269 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact271 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact272 : Countable ℕ :=
  have h496 : Countable ℕ := inferInstance
  let : Countable ℕ := h496
  (by
    let X := ℕ
    let h_countable := h496
    exact (inferInstance))
theorem fact273 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact274 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact275 : T1Space ℕ :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact276 : TopologyByExample.DSpace ℕ :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact277 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact278 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact279 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic13 _ _ fact267 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
theorem fact280 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact281 : TopologyByExample.SoberSpace ℕ :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact282 : T0Space ℕ :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact283 : TopologyByExample.TDSpace ℕ :=
  propLogic33 _ _ _ fact282 fact259 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact284 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
theorem fact285 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact286 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact287 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact288 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact289 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact290 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact291 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact290 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact292 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact293 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact294 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact295 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact296 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact297 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h546 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h546
  have h547 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h546
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h547
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h546
    let h_infinite := h547
    exact (Infinite.not_finite))
theorem fact298 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact285 fact297 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact299 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact300 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact301 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact302 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact303 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact304 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h560 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h560
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h560
    exact (not_countable))
theorem fact305 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact306 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact307 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact308 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ fact298 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact309 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact310 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic34 _ _ _ fact292 fact306 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact311 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ _ fact309 fact304 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact312 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact313 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact314 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic33 _ _ _ fact313 fact288 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact315 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact316 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact317 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h585 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h585
  have h586 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h585
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h586
  have h587 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h585
    let h_nontrivial := h586
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h587
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h585
    let h_nontrivial := h586
    let h_nonempty := h587
    exact (inferInstance))
theorem fact318 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact319 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact320 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact321 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact322 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact323 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact324 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact325 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact326 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact327 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact328 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic36 _ _ _ fact325 fact327 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact329 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact330 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact331 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h611 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h611
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h611
    exact (not_countable))
theorem fact332 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact333 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ fact317 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact334 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact335 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic38 _ _ _ fact316 fact333 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact336 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ fact335 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact337 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact338 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic34 _ _ _ fact321 fact332 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact339 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35 _ _ _ fact319 fact331 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact340 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact341 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact319 fact340 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact342 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact340 fact316 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact343 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ _ _ fact322 fact319 fact334 fact331 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact344 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact341 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact345 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ fact328 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact346 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact347 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact348 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact349 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ _ fact346 fact348 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact350 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact351 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact352 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact353 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact354 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact355 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact356 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ _ fact355 fact346 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact357 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact358 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact359 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact360 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact358 fact359 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact361 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ _ fact354 fact357 fact360 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact362 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ fact348 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact363 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic41 _ _ _ fact361 fact362 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact364 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ _ fact350 fact346 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact365 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact366 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact367 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact368 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic35 _ _ _ fact356 fact359 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact369 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ _ fact367 fact368 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact370 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact371 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact372 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic36 _ _ _ fact371 fact351 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact373 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact346 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact374 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ fact359 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact375 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ _ fact350 fact346 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact376 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact375 fact348 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact377 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact378 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact379 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic34 _ _ _ fact355 fact346 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact380 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact379 fact348 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact381 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ fact359 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact382 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact346 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact383 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact384 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ _ fact382 fact383 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact385 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact346 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact385 fact349 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact387 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ fact377 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact388 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact389 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ fact388 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact390 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic43 _ _ _ fact382 fact389 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact391 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact392 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact393 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact394 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h722 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h721 : T2Space TopologyByExample.OpenLongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact393 h722
    exact h721
theorem fact395 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact396 : TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic44 _ _ _ _ _ _ _ _ _ _ fact394 fact395 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact397 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact398 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact399 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact400 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact401 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ fact398 fact400 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact402 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic12 _ _ fact401 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact403 : ¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic5 _ _ _ fact396 fact402 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact404 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact405 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact394 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact406 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ fact405 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact407 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact408 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic7 _ _ _ fact407 fact392 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact409 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact394 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact410 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact411 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ fact394 fact410 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact412 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ fact411 fact410 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact413 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact414 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic45 _ _ _ _ fact409 fact413 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact415 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact416 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ fact415 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact417 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact418 : ¬(Countable (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ fact417 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact419 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact420 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact421 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ fact420 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact422 : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic14 _ _ fact421 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
theorem fact423 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact424 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact425 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic46 _ _ _ fact423 fact424 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact426 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact405 fact425 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact427 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ fact420 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact428 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic12 _ _ fact427 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
theorem fact429 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic7 _ _ _ fact407 fact392 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact430 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact431 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic12 _ _ fact430 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact432 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact433 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ fact432 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact434 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact435 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact434 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact436 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact437 : ¬(TopologyByExample.CSpace TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact434 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact438 : ¬(TopologyByExample.BSpace TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact437 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MetricFan)))
theorem fact439 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact440 : BaireSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
theorem fact441 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact442 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact443 : TopologyByExample.KCSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MetricFan)))
theorem fact444 : TopologyByExample.CoherentSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MetricFan)))
theorem fact445 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact446 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact445 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact447 : ¬(PrespectralSpace TopologyByExample.MetricFan) :=
  propLogic2 _ _ fact434 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact448 : TopologyByExample.SoberSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MetricFan)))
theorem fact449 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan) :=
  propLogic36 _ _ _ fact448 fact434 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact450 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact451 : T1Space TopologyByExample.MetricFan :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact452 : TopologyByExample.DSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MetricFan)))
theorem fact453 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic13 _ _ fact446 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact454 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan) :=
  propLogic13 _ _ fact446 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact455 : TopologyByExample.TDSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MetricFan)))
theorem fact456 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan) :=
  propLogic7 _ _ _ fact455 fact435 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact457 : T0Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact458 : TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MetricFan)))
theorem fact459 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact460 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact461 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact462 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic0 _ _ fact461 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact463 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact464 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact465 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic34 _ _ _ fact462 fact464 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact466 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact467 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ _ fact463 fact466 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact468 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact469 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact470 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact471 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact472 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic13 _ _ fact471 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact473 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic7 _ _ _ fact468 fact472 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact474 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic34 _ _ _ fact462 fact464 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact475 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic13 _ _ fact459 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact476 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact477 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact478 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic13 _ _ fact476 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact479 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic13 _ _ fact478 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact480 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic13 _ _ fact479 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact481 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic43 _ _ _ fact477 fact480 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact482 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic45 _ _ _ _ fact264 fact271 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact483 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic48 _ _ _ fact482 fact271 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact484 : Countable (OnePoint ℕ) :=
  propLogic16 _ _ fact272 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact485 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic48 _ _ _ fact484 fact272 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact486 : T0Space (OnePoint ℕ) :=
  propLogic16 _ _ fact282 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact487 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic48 _ _ _ fact486 fact282 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact488 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact73 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact489 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact80 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact490 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact491 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact490 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact492 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact79 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact493 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact494 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact493 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact495 : PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact104 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact496 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact106 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact497 : Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact117 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact498 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact499 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact500 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact210 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact501 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact72 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact502 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h893 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact503 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact105 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact504 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact228 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact505 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact144 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact506 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact236 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact507 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact508 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact507 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact509 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic24 _ _ fact157 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact510 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h910 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact511 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h913 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact512 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic22 _ _ fact235 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact513 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h918 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact514 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic15 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact515 : Countable ℚ := inferInstance
theorem fact516 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact517 : FirstCountableTopology ℚ :=
  propLogic1 _ _ fact516 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact518 : SecondCountableTopology ℚ :=
  propLogic34 _ _ _ fact515 fact517 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact519 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact520 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact521 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic49 _ _ _ _ fact514 fact519 fact520 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact522 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact521 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact523 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact524 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic13 _ _ fact523 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact525 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact526 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact525 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact527 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact526 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact528 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
theorem fact529 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact528 («conditional_rule.open-extension-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact530 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact525 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact531 : T2Space ℚ :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact532 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic50 _ _ fact531 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact533 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact532 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact534 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact535 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact536 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact535 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact523 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact538 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact520 («conditional_rule.open-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact539 : RegularSpace ℚ :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact540 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic51 _ _ _ fact531 fact539 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact541 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic0 _ _ fact540 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact542 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic6 _ _ _ fact514 fact541 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact543 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact542 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact544 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact545 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic13 _ _ fact544 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact546 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact545 («conditional_rule.open-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact547 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact548 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact547 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition549 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := by
  have h979 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
  exact h979
theorem fact550 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h980 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition549
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact551 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact524 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic13 _ _ fact544 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact552 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact554 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic52 _ _ fact516 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact555 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact554 («conditional_rule.open-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact556 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact519 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact557 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact540 («conditional_rule.open-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact558 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic35 _ _ _ fact554 fact521 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact559 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact558 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact560 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact514 («conditional_rule.open-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact561 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1003 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition549
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact562 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1006 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition549
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact563 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1009 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition549
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact564 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ fact541 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact565 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1014 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition549
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition566 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1022 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1022
  have h1023 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1022
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1023
  have h1021 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1022
    let h_infinite := h1023
    exact (inferInstance))
  exact h1021
theorem fact567 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1020 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  have _h1024 : Nonempty (WithDiscreteTopology ℝ) := condition566
  propLogic53 _ _ _ _ _ fact178 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact568 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic54 _ _ _ fact567 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact569 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic20 _ _ _ fact568 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact570 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic22 _ _ fact569 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact571 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact572 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact573 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic26 _ _ _ fact572 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact574 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic22 _ _ fact573 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact575 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact576 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact577 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact578 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact577 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact579 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact580 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact579 fact307 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact581 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic55 _ _ _ fact578 fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact582 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic23 _ _ _ fact576 fact581 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact583 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ fact582 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact584 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact585 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact586 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact587 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact586 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact588 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact587 fact292 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact589 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact590 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact589 fact306 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact591 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic34 _ _ _ fact588 fact590 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact592 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic55 _ _ _ fact585 fact591 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact593 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic23 _ _ _ fact584 fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact594 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ fact593 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact595 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1069 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  propLogic12 _ _ fact311 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact596 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic54 _ _ _ fact595 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact597 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic20 _ _ _ fact596 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact598 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic22 _ _ fact597 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact599 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact600 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic28 _ _ _ fact599 fact572 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact601 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic2 _ _ fact600 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact602 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic26 _ _ _ fact601 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact603 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic22 _ _ fact602 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact604 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact605 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact244 fact313 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact606 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic55 _ _ _ fact604 fact605 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact607 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic23 _ _ _ fact599 fact606 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact608 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ fact607 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact609 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic26 _ _ _ fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact610 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic22 _ _ fact609 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact611 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact612 : T2Space ℝ :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact613 : T1Space ℝ :=
  propLogic1 _ _ fact612 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact614 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact615 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact616 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition617 : Nonempty ℝ := by
  have h1104 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1104
theorem fact618 : ¬(Subsingleton ℝ) :=
  have _h1105 : Nonempty ℝ := condition617
  propLogic13 _ _ fact616 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact619 : ¬(DiscreteTopology ℝ) :=
  propLogic46 _ _ _ fact615 fact618 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact620 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic3 _ _ _ fact613 fact619 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact621 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h1109 : Nonempty ℝ := condition617
  have _h1110 : Nonempty ℝ := condition617
  propLogic56 _ _ fact620 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact622 : TopologyByExample.KCSpace ℝ :=
  propLogic1 _ _ fact612 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact623 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact624 : ¬(IndiscreteTopology ℝ) :=
  propLogic13 _ _ fact623 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact625 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic38 _ _ _ fact615 fact624 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact626 : ¬(PrespectralSpace ℝ) :=
  propLogic5 _ _ _ fact622 fact625 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact627 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic2 _ _ fact626 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact628 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h1123 : Nonempty ℝ := condition617
  have _h1124 : Nonempty ℝ := condition617
  propLogic56 _ _ fact627 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact629 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact630 : BaireSpace ℝ :=
  propLogic1 _ _ fact629 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact631 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact632 : LocallyCompactSpace ℝ :=
  propLogic34 _ _ _ fact615 fact631 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact633 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic0 _ _ fact622 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact634 : BaireSpace (ℝ × ℝ) :=
  have _h1133 : Nonempty ℝ := condition617
  have _h1134 : Nonempty ℝ := condition617
  propLogic57 _ _ _ _ _ fact630 fact632 fact633 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact635 : TopologyByExample.TDSpace ℝ :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact636 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic7 _ _ _ fact635 fact620 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact637 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h1141 : Nonempty ℝ := condition617
  have _h1142 : Nonempty ℝ := condition617
  propLogic56 _ _ fact636 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact638 : T2Space (ℝ × ℝ) :=
  propLogic58 _ _ fact612 fact612 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact639 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact638 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact640 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact639 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact641 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h1151 : Nonempty ℝ := condition617
  have _h1152 : Nonempty ℝ := condition617
  propLogic56 _ _ fact623 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact642 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h1155 : Nonempty ℝ := condition617
  have _h1156 : Nonempty ℝ := condition617
  propLogic56 _ _ fact626 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact643 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic1 _ _ fact632 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact644 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic58 _ _ fact643 fact643 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact645 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact646 : ¬(Countable ℝ) :=
  propLogic46 _ _ _ fact645 fact618 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact647 : ¬(Countable (ℝ × ℝ)) :=
  have _h1165 : Nonempty ℝ := condition617
  have _h1166 : Nonempty ℝ := condition617
  propLogic56 _ _ fact646 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact648 : TopologyByExample.DSpace ℝ :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact649 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic58 _ _ fact648 fact648 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact650 : ¬(Finite ℝ) :=
  propLogic13 _ _ fact623 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact651 : ¬(Finite (ℝ × ℝ)) :=
  have _h1175 : Nonempty ℝ := condition617
  have _h1176 : Nonempty ℝ := condition617
  propLogic56 _ _ fact650 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact652 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact631 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact653 : FirstCountableTopology ℝ :=
  propLogic1 _ _ fact652 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact654 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic58 _ _ fact653 fact653 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact655 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic58 _ _ fact632 fact632 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact656 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic13 _ _ fact623 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact657 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h1189 : Nonempty ℝ := condition617
  have _h1190 : Nonempty ℝ := condition617
  propLogic56 _ _ fact656 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact658 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic7 _ _ _ fact635 fact620 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact659 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h1195 : Nonempty ℝ := condition617
  have _h1196 : Nonempty ℝ := condition617
  propLogic59 _ _ _ fact658 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact660 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic58 _ _ fact652 fact652 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact661 : TopologyByExample.SoberSpace ℝ :=
  propLogic1 _ _ fact612 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact662 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic58 _ _ fact661 fact661 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact663 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic58 _ _ fact635 fact635 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact664 : T0Space ℝ :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact665 : T0Space (ℝ × ℝ) :=
  propLogic58 _ _ fact664 fact664 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact666 : T1Space (ℝ × ℝ) :=
  propLogic58 _ _ fact613 fact613 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact667 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic58 _ _ fact633 fact633 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℝ)) (Y := (ℝ)))
theorem fact668 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1215 : Nonempty ℝ := condition617
  have _h1216 : Nonempty ℝ := condition617
  propLogic56 _ _ fact625 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact669 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact670 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact671 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact672 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic49 _ _ _ _ fact669 fact670 fact671 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact673 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact674 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact673 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact675 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact676 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact677 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic34 _ _ _ fact674 fact676 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact678 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact677 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact679 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ _ fact675 fact678 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact680 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact681 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact682 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact673 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact683 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic1 _ _ fact675 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact684 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic13 _ _ fact671 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact685 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic1 _ _ fact670 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact686 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact687 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic13 _ _ fact686 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact688 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic13 _ _ fact687 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact689 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic2 _ _ fact688 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact690 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact691 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic34 _ _ _ fact674 fact676 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact692 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic13 _ _ fact687 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact693 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic13 _ _ fact692 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact694 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic43 _ _ _ fact669 fact693 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1254 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1254
theorem fact696 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1253 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h1255 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic60 _ _ _ _ _ _ _ fact490 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact697 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact698 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1258 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h1259 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic61 _ _ _ _ _ fact697 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact699 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact700 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact104 fact699 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact701 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact702 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact701 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact703 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact106 fact702 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact704 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact705 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact706 : TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact498 fact705 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact707 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1274 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic12 _ _ fact72 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact708 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact709 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1279 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h1280 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic62 _ _ _ fact708 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact710 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact105 fact701 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact711 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h1286 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic19 _ _ _ fact236 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact712 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact713 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact507 fact712 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact714 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact715 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact157 fact714 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact716 : T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact156 fact704 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact717 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic13 _ _ fact490 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact718 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic63 _ _ _ _ fact96 fact117 fact717 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact719 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1303 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h1304 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic19 _ _ _ fact718 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact720 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1307 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h1308 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic32 _ _ _ _ _ fact235 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact721 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic13 _ _ fact718 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact722 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic43 _ _ _ fact157 fact721 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact723 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1315 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition74
  have _h1316 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition695
  propLogic19 _ _ _ fact722 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact724 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact725 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact724 fact194 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact726 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact727 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact728 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact726 fact727 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact729 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition730 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1329 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1330 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1329
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1330
  have h1328 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1329
    let h_nonempty := h1330
    exact (inferInstance))
  exact h1328
theorem fact731 : ¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1331 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1332 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic64 _ _ _ _ _ _ _ fact729 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact732 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact726 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact733 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact727 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact734 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact732 fact733 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact735 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact736 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact735 fact185 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact737 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ fact736 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
theorem fact738 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1346 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1346
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact739 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact738 fact186 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact740 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact735 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact741 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact742 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact740 fact741 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact743 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact744 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact743 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact745 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact744 fact196 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact746 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1363 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1363
  have h1364 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1363
    let h_countable_bounded := h1364
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact747 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact746 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact748 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1366 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1367 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact747 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact749 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact750 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1370 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1371 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact749 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact751 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact752 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact751 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact753 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1376 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1377 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact752 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact754 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact755 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact756 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact754 fact755 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact757 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact758 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ _ fact757 fact749 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact759 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact758 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact760 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1391 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1392 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic62 _ _ _ fact759 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact761 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact743 fact195 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact762 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1397 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1398 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic32 _ _ _ _ _ fact751 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact763 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact746 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact764 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1403 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic12 _ _ fact763 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact765 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact758 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact766 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1408 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1409 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact765 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact767 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic33 _ _ _ fact757 fact724 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact768 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic33 _ _ _ fact246 fact194 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact769 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact767 fact768 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact770 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact757 fact246 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact771 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic13 _ _ fact749 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact772 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1422 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1423 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact771 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact773 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic13 _ _ fact771 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact774 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1428 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1429 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact773 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact775 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1432 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1433 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic32 _ _ _ _ _ fact758 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact776 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact777 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact776 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact778 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact777 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact779 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact763 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact780 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ _ fact778 fact779 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact781 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic13 _ _ fact780 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact782 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1447 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition730
  have _h1448 : Nonempty TopologyByExample.NatUpperSpace := condition167
  propLogic19 _ _ _ fact781 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact783 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1454 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1454
  (by
    let X := ℕ
    let h_infinite := h1454
    exact (inferInstance))
theorem fact784 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1456 : Countable ℕ := inferInstance
  let : Countable ℕ := h1456
  have h1457 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1457
  (by
    let X := ℕ
    let h_countable := h1456
    let h_infinite := h1457
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact785 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic65 _ _ _ fact783 fact784 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact786 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact785 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition787 : Nonempty (CofiniteTopology ℕ) := by
  have h1461 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1461
  have h1460 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1461
    exact (inferInstance))
  exact h1460
theorem fact788 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1462 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1463 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact786 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact789 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact790 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact789 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact792 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact793 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact790 fact792 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact794 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact793 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact795 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1475 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1476 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact794 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact796 : Countable (CofiniteTopology ℕ) :=
  have h1482 : Countable ℕ := inferInstance
  let : Countable ℕ := h1482
  (by
    let X := ℕ
    let h_countable := h1482
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact797 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1484 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1484
  (by
    let X := ℕ
    let h_infinite := h1484
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact798 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic66 _ _ _ _ fact796 fact789 fact797 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact799 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1486 : Nonempty (CofiniteTopology ℕ) := condition787
  propLogic2 _ _ fact798 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact800 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1488 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1489 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic60 _ _ _ _ _ _ _ fact799 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact801 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1492 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1493 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact793 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact802 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact803 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact802 fact90 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact804 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ fact803 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact805 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact806 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact805 fact97 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact807 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact802 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact808 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact809 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact807 fact808 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact810 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact807 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact811 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact810 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact812 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact811 fact110 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact813 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact796 fact118 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact814 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact815 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact790 fact814 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact816 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact817 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic13 _ _ fact816 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact818 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact817 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact819 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1523 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1524 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact818 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact820 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1529 : Countable ℕ := inferInstance
  let : Countable ℕ := h1529
  (by
    let X := ℕ
    let h_countable := h1529
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact821 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact820 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact822 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic8 _ _ _ fact118 fact108 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact823 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact822 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact824 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact821 fact823 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact825 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact826 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1539 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1540 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic62 _ _ _ fact825 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact827 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact810 fact109 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact828 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact789 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact829 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ _ fact828 fact786 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact830 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1549 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1550 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic32 _ _ _ _ _ fact829 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact831 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact820 fact822 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact832 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1555 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1556 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact792 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact833 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1559 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1560 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic29 _ _ _ fact152 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact834 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact789 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact835 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ _ fact834 fact158 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact836 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic13 _ _ fact152 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact837 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1569 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1570 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic29 _ _ _ fact836 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact838 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1574 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1574
  (by
    let X := ℕ
    let h_infinite := h1574
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact839 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1575 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1576 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact838 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact840 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1579 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1580 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic32 _ _ _ _ _ fact791 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact841 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact842 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1584 : Nonempty (CofiniteTopology ℕ) := condition787
  propLogic67 _ _ _ _ _ _ fact805 fact820 fact789 fact797 fact841 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact843 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1586 : Nonempty (CofiniteTopology ℕ) := condition787
  have _h1587 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic19 _ _ _ fact842 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact844 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1592 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1593 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1592
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1593
  (by
    let X := ℝ
    let h_continuum := h1592
    let h_uncountable := h1593
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact845 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact844 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition846 : Nonempty (CofiniteTopology ℝ) := by
  have h1596 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1597 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1596
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1597
  have h1598 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1596
    let h_uncountable := h1597
    exact (inferInstance))
  let : Infinite ℝ := h1598
  have h1595 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1596
    let h_uncountable := h1597
    let h_infinite := h1598
    exact (inferInstance))
  exact h1595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition847 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1600 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1600
theorem fact848 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1599 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1601 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact845 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact849 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact850 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact849 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact851 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact852 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact851 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact853 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic42 _ _ _ fact850 fact852 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact854 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact853 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact855 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1613 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1614 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact854 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact856 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact857 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact858 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact857 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact859 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact858 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact860 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact861 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact860 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact862 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  have _h1623 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1624 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic68 _ _ _ _ _ _ _ fact856 fact859 fact861 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact863 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1627 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1628 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact853 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact864 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact865 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact864 fact857 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact866 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ fact865 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact867 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact868 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact857 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact869 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact867 fact868 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact870 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact864 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact871 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact870 fact858 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact872 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact870 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact873 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact874 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact859 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact875 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact873 fact874 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact876 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1654 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1655 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1654
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1655
  (by
    let X := ℝ
    let h_continuum := h1654
    let h_uncountable := h1655
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact877 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1657 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1658 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1657
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1658
  have h1659 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1657
    let h_uncountable := h1658
    exact (inferInstance))
  let : Infinite ℝ := h1659
  (by
    let X := ℝ
    let h_continuum := h1657
    let h_uncountable := h1658
    let h_infinite := h1659
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact878 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic69 _ _ _ _ fact849 fact876 fact877 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact879 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1661 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1662 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact878 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact880 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact881 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ _ fact880 fact861 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact882 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact850 fact881 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact883 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic13 _ _ fact844 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact884 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact883 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact885 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1673 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1674 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact884 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact886 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1677 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic12 _ _ fact844 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact887 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact851 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact888 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1682 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1683 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic62 _ _ _ fact887 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact889 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact872 fact859 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact890 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact849 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact891 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact890 fact845 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact892 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1692 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1693 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic32 _ _ _ _ _ fact891 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact893 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1696 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic12 _ _ fact883 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact894 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1699 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1700 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact852 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact895 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact896 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1703 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1704 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic29 _ _ _ fact895 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact897 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact849 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact898 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact897 fact880 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact899 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic13 _ _ fact895 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact900 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1713 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1714 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic29 _ _ _ fact899 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact901 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1718 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1719 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1718
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1719
  have h1720 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1718
    let h_uncountable := h1719
    exact (inferInstance))
  let : Infinite ℝ := h1720
  (by
    let X := ℝ
    let h_continuum := h1718
    let h_uncountable := h1719
    let h_infinite := h1720
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact902 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1721 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1722 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact901 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact903 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1725 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1726 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic32 _ _ _ _ _ fact851 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact904 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic13 _ _ fact901 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact905 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic43 _ _ _ fact897 fact904 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact906 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1733 : Nonempty (CofiniteTopology ℝ) := condition846
  have _h1734 : Nonempty TopologyByExample.SpecRealSpace := condition847
  propLogic19 _ _ _ fact905 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact907 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact908 : ¬(Subsingleton Bool) :=
  have h1743 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1743
  (by
    let X := Bool
    let h_nontrivial := h1743
    exact (not_subsingleton X))
theorem fact909 : ¬(PreconnectedSpace Bool) :=
  propLogic5 _ _ _ fact907 fact908 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact910 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic13 _ _ fact909 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact911 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic70 _ _ _ fact910 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact912 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic2 _ _ fact911 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition913 : Nonempty ℕ := by
  have h1749 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1749
  have h1748 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1749
    exact (inferInstance))
  exact h1748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition914 : Nonempty (ℕ → Bool) := by
  have h1751 : Nonempty (ℕ → Bool) := inferInstance
  exact h1751
theorem fact915 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have _h1750 : Nonempty ℕ := condition913
  have _h1752 : Nonempty (ℕ → Bool) := condition914
  propLogic29 _ _ _ fact912 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact916 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact907 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact917 : T2Space Bool :=
  propLogic0 _ _ fact916 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact918 : T1Space Bool :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact919 : T1Space (ℕ → Bool) :=
  propLogic24 _ _ fact918 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact920 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic1 _ _ fact919 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact921 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic7 _ _ _ fact920 fact912 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact922 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact921 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact923 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1769 : Nonempty ℕ := condition913
  have _h1770 : Nonempty (ℕ → Bool) := condition914
  propLogic29 _ _ _ fact922 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact924 : RegularSpace Bool :=
  propLogic0 _ _ fact916 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact925 : RegularSpace (ℕ → Bool) :=
  propLogic24 _ _ fact924 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact926 : Finite Bool :=
  have h1781 : Finite Bool := inferInstance
  let : Finite Bool := h1781
  (by
    let X := Bool
    let h_finite := h1781
    exact (inferInstance))
theorem fact927 : CompactSpace Bool :=
  propLogic1 _ _ fact926 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact928 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic71 _ _ fact927 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact929 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic6 _ _ _ fact925 fact928 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact930 : TopologyByExample.KCSpace Bool :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact931 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic0 _ _ fact930 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact932 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic24 _ _ fact931 («conditional_rule.countable-power-well-filtered» (X := (Bool)))
theorem fact933 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have _h1791 : Nonempty ℕ := condition913
  have _h1792 : Nonempty (ℕ → Bool) := condition914
  propLogic68 _ _ _ _ _ _ _ fact261 fact929 fact932 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact934 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1795 : Nonempty ℕ := condition913
  have _h1796 : Nonempty (ℕ → Bool) := condition914
  propLogic29 _ _ _ fact921 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact935 : T2Space (ℕ → Bool) :=
  propLogic24 _ _ fact917 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact936 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact263 fact935 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact937 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
theorem fact938 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ fact937 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
theorem fact939 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1807 : Nonempty ℕ := condition913
  have _h1808 : Nonempty (ℕ → Bool) := condition914
  propLogic19 _ _ _ fact267 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact940 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact907 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact941 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic24 _ _ fact940 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact942 : PrespectralSpace (ℕ → Bool) :=
  propLogic31 _ _ _ fact941 fact929 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact943 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact270 fact942 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact944 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact929 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact945 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact271 fact944 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact946 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact947 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have _h1823 : Nonempty ℕ := condition913
  have _h1824 : Nonempty (ℕ → Bool) := condition914
  propLogic29 _ _ _ fact946 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact948 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact949 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact950 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact949 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact951 : FirstCountableTopology (ℕ → Bool) :=
  propLogic24 _ _ fact950 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact952 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact278 fact951 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact953 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact269 fact929 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact954 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact907 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact955 : T0Space Bool :=
  propLogic0 _ _ fact954 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact956 : T0Space (ℕ → Bool) :=
  propLogic24 _ _ fact955 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact957 : SecondCountableTopology (ℕ → Bool) :=
  propLogic24 _ _ fact949 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact958 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic11 _ _ _ _ fact956 fact957 fact946 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact959 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1847 : Nonempty ℕ := condition913
  have _h1848 : Nonempty (ℕ → Bool) := condition914
  propLogic29 _ _ _ fact958 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact960 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic7 _ _ _ fact920 fact912 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact961 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have _h1853 : Nonempty ℕ := condition913
  have _h1854 : Nonempty (ℕ → Bool) := condition914
  propLogic72 _ _ _ _ _ fact960 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact962 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact277 fact957 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact963 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact283 fact920 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact964 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact282 fact956 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact965 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic1 _ _ fact907 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact966 : BaireSpace Bool :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact967 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact320 fact966 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact968 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact969 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact968 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact970 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact968 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact971 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact972 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact973 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic34 _ _ _ fact971 fact972 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact974 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition975 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1880 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1880
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition976 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1881 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition975
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1881
  have h1879 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1879
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition977 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1883 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1883
theorem fact978 : BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1882 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition976
  have _h1884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition977
  propLogic74 _ _ _ _ _ _ _ fact967 fact969 fact974 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact979 : AlexandrovDiscrete Bool :=
  propLogic1 _ _ fact926 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact980 : TopologyByExample.BSpace Bool :=
  propLogic0 _ _ fact979 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact981 : TopologyByExample.CSpace Bool :=
  propLogic0 _ _ fact980 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact982 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact321 fact981 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact983 : TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic31 _ _ _ fact982 fact971 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact984 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact985 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1897 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition976
  have _h1898 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition977
  propLogic75 _ _ _ _ _ fact984 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact986 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact322 fact927 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact987 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact988 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic31 _ _ _ fact986 fact987 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact989 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
theorem fact990 : TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic31 _ _ _ fact989 fact972 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact991 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact334 fact950 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact992 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact968 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact993 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic31 _ _ _ fact991 fact992 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact994 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic34 _ _ _ fact983 fact990 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact995 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic76 _ _ _ fact339 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact996 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1917 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition977
  propLogic12 _ _ fact995 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact997 : TopologyByExample.SoberSpace Bool :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact998 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact341 fact997 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact999 : TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic31 _ _ _ fact998 fact973 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1000 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact340 fact955 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1001 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1002 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic31 _ _ _ fact1000 fact1001 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1003 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact344 fact931 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1004 : TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic31 _ _ _ fact1003 fact974 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1005 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic36 _ _ _ fact158 fact152 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1006 : Nonempty TopologyByExample.Telophase := by
  have h1936 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1936
theorem fact1007 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1937 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1938 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic20 _ _ _ fact1005 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1008 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact1009 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic2 _ _ fact1008 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1010 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1943 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1944 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic26 _ _ _ fact1009 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1011 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1012 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic34 _ _ _ fact108 fact814 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1013 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact1012 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1014 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1951 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1952 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic74 _ _ _ _ _ _ _ fact1011 fact109 fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1015 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact1016 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1015 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact1017 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic2 _ _ fact1009 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact1018 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact1016 fact1017 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1019 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1961 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1962 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic26 _ _ _ fact1018 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1020 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact1021 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1965 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1966 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic30 _ _ _ _ _ fact1020 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1022 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact1023 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1022 fact97 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1024 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1971 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1972 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic26 _ _ _ fact1008 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1025 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact1026 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1025 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact1027 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1026 fact110 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1028 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact1029 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1028 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact1030 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact1031 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic65 _ _ _ fact1029 fact1030 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact1032 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1983 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1984 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic26 _ _ _ fact1031 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1033 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1015 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact1034 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1033 fact814 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1035 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1036 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1991 : Nonempty TopologyByExample.Telophase := condition1006
  have _h1992 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic20 _ _ _ fact1035 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1037 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact1038 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic1 _ _ fact1037 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact1039 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1038 fact823 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1040 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic7 _ _ _ fact90 fact1035 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1041 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2001 : Nonempty TopologyByExample.Telophase := condition1006
  have _h2002 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic77 _ _ _ fact1040 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1042 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1025 fact109 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1043 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic13 _ _ fact1020 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1044 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2009 : Nonempty TopologyByExample.Telophase := condition1006
  have _h2010 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic26 _ _ _ fact1043 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact1016 fact1017 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2015 : Nonempty TopologyByExample.Telophase := condition1006
  have _h2016 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic78 _ _ _ _ _ fact1045 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1047 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1037 fact822 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1048 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact1049 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1048 fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1050 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2023 : Nonempty TopologyByExample.Telophase := condition1006
  have _h2024 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic20 _ _ _ fact152 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1051 : T0Space TopologyByExample.Telophase :=
  propLogic1 _ _ fact1015 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact1052 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1051 fact158 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1053 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2031 : Nonempty TopologyByExample.Telophase := condition1006
  have _h2032 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic20 _ _ _ fact836 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1054 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic13 _ _ fact836 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1055 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2037 : Nonempty TopologyByExample.Telophase := condition1006
  have _h2038 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic20 _ _ _ fact1054 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1056 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact1048 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1057 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1056 fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1058 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic13 _ _ fact1054 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1059 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic43 _ _ _ fact158 fact1058 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1060 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2049 : Nonempty TopologyByExample.Telophase := condition1006
  have _h2050 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic20 _ _ _ fact1059 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1061 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1062 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1063 : ¬(LocallyCompactSpace ℚ) :=
  propLogic2 _ _ fact1062 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1064 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1065 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact1066 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic2 _ _ fact1065 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact1067 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic0 _ _ fact1061 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact1068 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic0 _ _ fact1067 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact1069 : SigmaCompactSpace ℚ :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact1070 : ¬(BaireSpace ℚ) :=
  propLogic79 _ _ _ _ _ fact1068 fact1069 fact531 fact1063 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact1071 : TopologyByExample.KCSpace ℚ :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact1072 : TopologyByExample.CoherentSpace ℚ :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact1073 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact1062 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1074 : ¬(PrespectralSpace ℚ) :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact1075 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact1076 : ParacompactSpace ℚ :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1077 : NormalSpace ℚ :=
  propLogic6 _ _ _ fact1076 fact531 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1078 : R0Space ℚ :=
  propLogic1 _ _ fact539 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact1079 : CompletelyRegularSpace ℚ :=
  propLogic6 _ _ _ fact1077 fact1078 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact1080 : TopologyByExample.SoberSpace ℚ :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact1081 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic36 _ _ _ fact1080 fact1063 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact1082 : T1Space ℚ :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1083 : TopologyByExample.DSpace ℚ :=
  propLogic1 _ _ fact1082 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1084 : ¬(Finite ℚ) :=
  propLogic13 _ _ fact1075 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic13 _ _ fact1073 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1086 : TopologyByExample.TDSpace ℚ :=
  propLogic1 _ _ fact1082 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1087 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic7 _ _ _ fact1086 fact1064 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℚ)))
theorem fact1088 : T0Space ℚ :=
  propLogic1 _ _ fact1082 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1089 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic0 _ _ fact1071 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1090 : ZeroDimensionalSpace ℚ :=
  propLogic8 _ _ _ fact515 fact1079 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1091 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1092 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1091 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1093 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1092 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1094 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1095 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact1096 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2111 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2111
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1097 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1098 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact1097 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1099 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1100 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic80 _ _ _ _ fact1099 fact1094 fact1092 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1101 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h2120 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h2120
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact1102 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1101 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1103 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1104 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact1103 fact1101 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1105 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2127 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2127
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1106 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact1105 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1107 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1108 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1107 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1109 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic13 _ _ fact1091 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1110 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic81 _ _ _ _ fact1099 fact1097 fact1091 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1111 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1110 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1112 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic35 _ _ _ fact1094 fact1093 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1113 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic35 _ _ _ fact1108 fact1102 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1114 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ fact1099 fact1113 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1115 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1116 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1117 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1118 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1117 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1119 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic82 _ _ _ fact1116 fact1118 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1120 : BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic23 _ _ _ fact1115 fact1119 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1121 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact1122 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1121 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1123 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic1 _ _ fact1122 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1124 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic1 _ _ fact969 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1125 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1123 fact1124 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1126 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact1125 fact197 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1127 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact110 fact1126 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1128 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic24 _ _ fact1127 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1129 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ fact1098 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1130 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1131 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1130 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1132 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1131 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1133 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic82 _ _ _ fact1129 fact1132 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1134 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic23 _ _ _ fact1128 fact1133 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1135 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1136 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1137 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1135 fact1136 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1138 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact1137 fact203 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1139 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact118 fact1138 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1140 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic24 _ _ fact1139 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1141 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ fact1099 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1142 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1143 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic31 _ _ _ fact1142 fact1117 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1144 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic82 _ _ _ fact1141 fact1143 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1145 : Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic23 _ _ _ fact1140 fact1144 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1146 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact207 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1147 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic54 _ _ _ fact1146 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1148 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic22 _ _ fact1147 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1149 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic26 _ _ _ fact1148 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1150 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic83 _ _ _ fact152 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1151 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic22 _ _ fact1150 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1152 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic26 _ _ _ fact1151 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1153 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact1154 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1153 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1155 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1154 fact1001 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1156 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact1155 fact247 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1157 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact158 fact1156 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1158 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic24 _ _ fact1157 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1159 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ fact1103 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1160 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1161 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1160 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1162 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic82 _ _ _ fact1159 fact1161 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1163 : T0Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic23 _ _ _ fact1158 fact1162 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1164 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h2229 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  let : Nonempty TopologyByExample.NatTopScottSpace := h2229
  have h2228 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h2228
theorem fact1165 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h2230 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition1164
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1166 : ¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic26 _ _ _ fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1167 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1168 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact291 fact1167 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1169 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact298 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1170 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1171 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1170 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1172 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact1171 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1173 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact303 fact1172 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1174 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact304 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1175 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1176 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1175 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1177 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact297 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1178 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1179 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1180 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic7 _ _ _ fact1178 fact1179 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1181 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1180 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1182 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact302 fact1171 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact308 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1184 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1185 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact310 fact1184 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1186 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1187 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1188 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic28 _ _ _ fact1187 fact1175 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1189 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact1188 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1190 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1189 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1191 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact313 fact1187 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1192 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1193 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1192 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1194 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic13 _ _ fact1192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1195 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1194 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1196 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1188 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1197 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic13 _ _ fact1194 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1198 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic43 _ _ _ fact1187 fact1197 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1199 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1198 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1200 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact1201 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1202 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact1203 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1202 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1204 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact1201 fact1203 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1205 : TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact1200 fact1204 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1206 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact572 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1207 : ¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic20 _ _ _ fact1206 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1208 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact576 fact578 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1209 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact991 fact1208 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1210 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact1211 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact338 fact1210 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1212 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact584 fact585 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1213 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact1211 fact1212 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1214 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic26 _ _ _ fact995 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1215 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact601 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1216 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic20 _ _ _ fact1215 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1217 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact599 fact604 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1218 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact1000 fact1217 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1219 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact600 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1220 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic20 _ _ _ fact1219 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1221 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact729 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1222 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact1223 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact1222 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1224 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact1223 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1225 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1224 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1226 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1121 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1227 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1228 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1227 fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1229 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1123 fact196 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1230 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact206 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1231 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ fact1224 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1232 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1231 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1233 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1121 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1234 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1233 fact755 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1235 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1236 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ fact1222 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1237 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact1236 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1238 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact1235 fact1237 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1239 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic46 _ _ _ fact1227 fact1238 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1240 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1241 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1122 fact195 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ fact1224 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1243 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1242 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1244 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1245 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1246 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic34 _ _ _ fact1244 fact1245 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1247 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1248 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1246 fact1247 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1249 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic34 _ _ _ fact1135 fact1233 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1250 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic34 _ _ _ fact202 fact755 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1251 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1249 fact1250 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1252 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic28 _ _ _ fact246 fact206 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1253 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact1252 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1254 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1253 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1255 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1154 fact246 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1256 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1257 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ fact1256 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1258 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact1235 fact1257 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1259 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic65 _ _ _ fact1153 fact1258 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1260 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1259 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1261 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1262 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic34 _ _ _ fact1235 fact1135 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1263 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic42 _ _ _ fact1262 fact1236 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1264 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic28 _ _ _ fact1261 fact1263 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1265 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1264 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1266 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1267 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1268 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic29 _ _ _ fact672 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1269 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1226 fact673 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1270 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1244 fact674 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1271 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact1272 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1271 fact680 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1273 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic19 _ _ _ fact1224 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1274 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1227 fact682 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1275 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1123 fact683 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1276 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic29 _ _ _ fact671 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1277 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic19 _ _ _ fact1231 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1278 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1233 fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1279 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic19 _ _ _ fact1239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1280 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1122 fact675 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic19 _ _ _ fact1242 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1282 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1249 fact670 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1283 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic29 _ _ _ fact686 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1284 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic82 _ _ _ fact1154 fact669 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1285 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic19 _ _ _ fact1259 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1286 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic19 _ _ _ fact1264 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1287 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic19 _ _ _ fact1238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1288 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact171 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1289 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact175 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1290 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact89 fact185 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1291 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ fact1290 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1292 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1271 fact1291 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1293 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic83 _ _ _ fact1224 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1294 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1123 fact197 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1295 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1135 fact203 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1296 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact207 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1297 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1298 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1122 fact221 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1299 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic83 _ _ _ fact1242 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1300 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact229 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1301 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact232 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1302 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact237 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1303 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1154 fact247 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1304 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic54 _ _ _ fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1305 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic26 _ _ _ fact1005 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1306 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact107 fact1226 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1307 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact108 fact1244 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1308 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1309 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact1308 fact1271 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1310 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact1224 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1311 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact808 fact1227 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1312 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact110 fact1123 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1313 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact118 fact1135 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1314 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact1231 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1315 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact823 fact1233 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1316 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact1239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1317 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact109 fact1122 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1318 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact1242 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1319 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact822 fact1249 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1320 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic26 _ _ _ fact152 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1321 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic23 _ _ _ fact158 fact1154 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1322 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact1259 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1323 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact1264 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1324 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact1238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1325 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1005 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1326 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact107 fact727 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1327 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact729 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1328 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact108 fact733 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1329 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1330 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1308 fact1329 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1331 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact97 fact186 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1332 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact808 fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1333 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact110 fact196 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1334 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact118 fact202 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1335 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact206 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1336 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact823 fact755 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1337 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1040 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1338 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact109 fact195 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1339 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic34 _ _ _ fact108 fact814 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1340 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact1339 fact1247 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1341 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact822 fact1250 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1342 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1253 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1343 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact152 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1344 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact158 fact246 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1345 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact836 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1346 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1054 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1347 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1348 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1059 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1349 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1350 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  have _h2565 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  have _h2566 : Nonempty TopologyByExample.NatTopScottSpace := condition75
  propLogic74 _ _ _ _ _ _ _ fact1349 fact109 fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1351 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact1167 fact1350 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1352 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact180 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1353 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1354 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact1353 fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1355 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact1175 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1356 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1170 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1357 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact579 fact823 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1358 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact1356 fact1357 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1359 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact1180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1360 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic34 _ _ _ fact1353 fact1356 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1361 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic34 _ _ _ fact200 fact579 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1362 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic31 _ _ _ fact1361 fact822 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1363 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact1360 fact1362 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1364 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact1189 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1365 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact240 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1366 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic23 _ _ _ fact1187 fact245 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1367 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact1192 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1368 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact1194 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact1188 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1370 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact1198 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1371 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1372 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1371 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1373 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1374 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic34 _ _ _ fact1371 fact1373 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1375 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1374 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1376 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2614 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2614
theorem fact1377 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2613 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  have _h2615 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1376
  propLogic68 _ _ _ _ _ _ _ fact1349 fact1372 fact1375 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1378 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1167 fact1377 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1379 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2620 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  have _h2621 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1376
  propLogic53 _ _ _ _ _ fact178 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1380 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic20 _ _ _ fact1379 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1381 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact1178 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1382 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1383 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact183 fact1382 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1384 : CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1381 fact1383 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1385 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1175 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1386 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1387 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic1 _ _ fact1386 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1388 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact579 fact1387 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1389 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1356 fact1388 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1390 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact587 fact1371 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1391 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact589 fact1373 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1392 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic34 _ _ _ fact1390 fact1391 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1393 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1184 fact1392 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1394 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact1361 fact1386 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1395 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1360 fact1394 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1396 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1189 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1397 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1398 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact244 fact1397 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1399 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1187 fact1398 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1400 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1188 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1401 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1402 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic36 _ _ _ fact604 fact1401 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1403 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1404 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1405 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact1404 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1406 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1407 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact729 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1408 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1409 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact1329 fact1203 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1410 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1202 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1411 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact186 fact1410 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1412 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1202 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1413 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact741 fact1412 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1414 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact1412 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1415 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1414 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1416 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact196 fact1415 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1417 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact206 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1418 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact755 fact578 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1419 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact1420 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic7 _ _ _ fact185 fact1419 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1421 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact1420 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1422 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact195 fact1414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1423 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact1247 fact585 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1424 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact1250 fact577 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1425 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact1253 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1426 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1401 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1427 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact246 fact604 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1428 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact1429 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact1428 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1430 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic13 _ _ fact1428 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1431 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact1430 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1432 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact1252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1433 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic13 _ _ fact1430 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1434 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic43 _ _ _ fact246 fact1433 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1435 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact1434 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1436 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1437 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic23 _ _ _ fact291 fact1436 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1438 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic23 _ _ _ fact1437 fact1378 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1439 : ¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic20 _ _ _ fact1380 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1440 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic20 _ _ _ fact1385 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1441 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic23 _ _ _ fact307 fact578 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1442 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic23 _ _ _ fact1441 fact1389 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1443 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic23 _ _ _ fact310 fact585 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1444 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic23 _ _ _ fact1443 fact1393 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1445 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1446 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic26 _ _ _ fact1445 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1447 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic20 _ _ _ fact1396 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1448 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic23 _ _ _ fact313 fact604 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1449 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic23 _ _ _ fact1448 fact1399 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1450 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic20 _ _ _ fact1400 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1451 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic82 _ _ _ fact483 fact1098 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1452 : TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic82 _ _ _ fact1451 fact106 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1453 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic82 _ _ _ fact485 fact1099 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1454 : Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic82 _ _ _ fact1453 fact117 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1455 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ fact1100 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1456 : ¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic19 _ _ _ fact1455 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1457 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ fact1112 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1458 : ¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic19 _ _ _ fact1457 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1459 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic82 _ _ _ fact487 fact1103 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1460 : T0Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic82 _ _ _ fact1459 fact157 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1461 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
theorem fact1462 : BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1461 fact1377 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1463 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic55 _ _ _ fact1436 fact1462 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1464 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic20 _ _ _ fact1379 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1465 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic54 _ _ _ fact1464 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1466 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
theorem fact1467 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact1466 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1468 : CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1467 fact1383 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1469 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic55 _ _ _ fact1410 fact1468 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1470 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
theorem fact1471 : ¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1470 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1472 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic54 _ _ _ fact1471 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1473 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
theorem fact1474 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic0 _ _ fact1473 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1475 : FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1474 fact1388 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1476 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic55 _ _ _ fact578 fact1475 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1477 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
theorem fact1478 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1477 fact1392 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1479 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic55 _ _ _ fact585 fact1478 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1480 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
theorem fact1481 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
theorem fact1482 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic84 _ _ _ _ fact1480 fact1466 fact1481 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1483 : ¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1482 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1484 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic54 _ _ _ fact1483 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1485 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic28 _ _ _ fact1480 fact1470 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1486 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic2 _ _ fact1485 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1487 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1486 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1488 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic54 _ _ _ fact1487 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1489 : T0Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1480 fact1398 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1490 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic55 _ _ _ fact604 fact1489 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1491 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1492 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic54 _ _ _ fact1491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1493 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact1494 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic13 _ _ fact1020 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1495 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic35 _ _ _ fact1028 fact1493 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact1496 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic35 _ _ _ fact1025 fact1008 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
