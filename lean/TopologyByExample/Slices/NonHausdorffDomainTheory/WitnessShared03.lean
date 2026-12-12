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
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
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
public import TopologyByExample.Theorems.FullNormality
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
public import TopologyByExample.Theorems.PSpaces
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
theorem fact0 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact1 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact2 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact3 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact4 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact5 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact6 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact7 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact8 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact9 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic10 _ _ fact8 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact10 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact11 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact12 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact13 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact14 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact15 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact16 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact17 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic14 _ _ fact4 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact18 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact20 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact21 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact22 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact23 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic70 _ _ _ _ fact7 fact11 fact17 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic14 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact25 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic38 _ _ _ fact22 fact24 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : T1Space TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact27 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
theorem fact28 : ¬(DiscreteTopology TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact29 : ¬(AlexandrovDiscrete TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic50 _ _ _ fact26 fact28 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact30 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic12 _ _ fact29 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact31 : ¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact32 : ¬(TopologyByExample.CSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact33 : ¬(TopologyByExample.BSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact34 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact35 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact36 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact32 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact37 : Countable TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact38 : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact39 : TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact40 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic35 _ _ _ _ _ fact37 fact38 fact39 fact31 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact41 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact40 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact42 : ¬(CompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact43 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact42 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact44 : ¬(PrespectralSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact45 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact44 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact46 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact38 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact47 : Countable (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact37 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact48 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact39 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact49 : ¬(Finite TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic14 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact50 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact49 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact51 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact52 : FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact53 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact52 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition54 : Nonempty TopologyByExample.CodedCylinderSpace.Point := by
  have h80 : Nonempty TopologyByExample.CodedCylinderSpace.Point := inferInstance
  exact h80
theorem fact55 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h81 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition54
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact56 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact31 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact57 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic14 _ _ fact42 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact58 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact57 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact59 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic56 _ _ _ _ fact37 fact52 fact31 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic120 _ _ _ fact59 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact61 : SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact51 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact62 : ¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic38 _ _ _ fact38 fact31 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact63 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact62 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact64 : TopologyByExample.TDSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact65 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact64 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact66 : T0Space TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact67 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact66 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact68 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h108 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition54
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact69 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h111 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition54
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact70 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic38 _ _ _ fact38 fact31 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact71 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact70 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact72 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h118 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition54
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact73 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact74 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact75 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition76 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h127 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h127
  have h128 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h127
    exact (inferInstance))
  let : Nonempty Bool := h128
  have h126 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h127
    let h_nonempty := h128
    exact (inferInstance))
  exact h126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition77 : Nonempty TopologyByExample.NatUpperSpace := by
  have h130 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h130
theorem fact78 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h129 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h131 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact75 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact79 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact78 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact80 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h136 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h137 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact74 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact81 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact80 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact82 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic4 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact83 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact84 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact85 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic53 _ _ _ fact84 fact75 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact86 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h149 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h150 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact85 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact87 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact86 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact88 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact89 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h155 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h156 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic90 _ _ _ _ _ fact88 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact90 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact89 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact91 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h164 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h164
  have h165 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h164
    exact (inferInstance))
  let : Nonempty Bool := h165
  (by
    let I := Bool
    let h_nontrivial := h164
    let h_nonempty := h165
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact92 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact93 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact94 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h168 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h169 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact93 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact95 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact94 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact96 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h174 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h175 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact73 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact97 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact96 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact98 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact99 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact100 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact101 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact100 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact102 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact103 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact99 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact104 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic8 _ _ fact103 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact105 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact106 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact107 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic14 _ _ fact91 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact108 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic11 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact109 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h198 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h199 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact108 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact110 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact109 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact111 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact112 : ¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h204 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h205 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic31 _ _ _ fact111 («conditional_rule.product-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact113 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact112 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact114 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic14 _ _ fact88 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact115 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact116 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h214 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h215 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact115 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact117 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact116 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact118 : FirstCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
theorem fact119 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact100 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact120 : FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact121 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic8 _ _ fact120 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition122 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := by
  have h227 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h227
  have h228 : Nonempty TopologyByExample.NatUpperSpace := condition77
  let : Nonempty TopologyByExample.NatUpperSpace := h228
  have h226 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := inferInstance
  exact h226
theorem fact123 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h229 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition122
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact124 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h233 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h234 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact114 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact125 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact124 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic53 _ _ _ fact84 fact75 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact127 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h241 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h242 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic32 _ _ _ _ _ fact126 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact128 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact127 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact129 : SecondCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  have h248 : Finite Bool := inferInstance
  let : Finite Bool := h248
  have h249 : Countable Bool := (by
    let I := Bool
    let h_finite := h248
    exact (inferInstance))
  let : Countable Bool := h249
  (by
    let I := Bool
    let h_finite := h248
    let h_countable := h249
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
theorem fact130 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact131 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic37 _ _ _ fact130 fact119 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact132 : SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact129 fact131 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact133 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic8 _ _ fact132 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact134 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact135 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic55 _ _ _ fact134 fact111 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact136 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact137 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h260 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h261 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic31 _ _ _ fact136 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact138 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact137 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact139 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic48 _ _ _ fact134 fact100 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact140 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact84 fact139 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact141 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic8 _ _ fact140 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact142 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact143 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact142 fact134 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact144 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic8 _ _ fact143 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact145 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h277 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition122
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact146 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h280 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition122
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact147 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h284 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h285 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic67 _ _ _ _ _ fact135 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact148 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic3 _ _ fact147 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact149 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h289 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition122
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact150 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic4 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact151 : Countable ℚ := inferInstance
theorem fact152 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact153 : FirstCountableTopology ℚ :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact154 : SecondCountableTopology ℚ :=
  propLogic37 _ _ _ fact151 fact153 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact155 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact156 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact157 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic17 _ _ _ _ fact150 fact155 fact156 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact158 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact157 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact160 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic14 _ _ fact159 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact161 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact162 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact163 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact162 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact164 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact165 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact161 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact166 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact167 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact166 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact168 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact169 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact168 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact170 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact159 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact171 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact156 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact172 : T2Space ℚ :=
  propLogic10 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact173 : RegularSpace ℚ :=
  propLogic10 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact174 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic81 _ _ _ fact172 fact173 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact175 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic10 _ _ fact174 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact176 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic29 _ _ _ fact150 fact175 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact177 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic21 _ _ fact176 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact178 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic14 _ _ fact166 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact179 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact178 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition180 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := by
  have h342 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
  exact h342
theorem fact181 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h343 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition180
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact182 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact160 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact183 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic14 _ _ fact166 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact184 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact183 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact185 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic82 _ _ fact152 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact186 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic22 _ _ _ fact185 fact176 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact187 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic21 _ _ fact174 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact188 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic23 _ _ _ fact185 fact157 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact189 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic19 _ _ fact188 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact190 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic21 _ _ fact150 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact191 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h364 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition180
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact192 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h367 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition180
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact193 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic21 _ _ fact175 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact194 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h372 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition180
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact195 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact75 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact196 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic2 _ _ fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact197 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact74 («conditional_rule.sum-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact198 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact197 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact199 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic4 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact200 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact201 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact200 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact202 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact88 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact203 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact202 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact204 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact93 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact205 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact204 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact206 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact73 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact207 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact206 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact208 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact209 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact210 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic10 _ _ fact209 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact211 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact212 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact213 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact212 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact214 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact213 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact215 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact216 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact211 fact215 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact217 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact99 fact216 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact218 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic8 _ _ fact217 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact219 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact220 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact219 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact221 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact222 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact223 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact224 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact225 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact226 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact221 fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact227 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic8 _ _ fact226 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact228 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact115 («conditional_rule.sum-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact229 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact228 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact230 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h442 : Countable ℕ := inferInstance
  let : Countable ℕ := h442
  (by
    let X := ℕ
    let h_countable := h442
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact231 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact230 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact232 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact233 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic57 _ _ _ fact232 fact213 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact234 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact235 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact231 fact234 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact236 : FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact118 fact235 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact237 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic8 _ _ fact236 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := by
  have h453 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h453
  have h452 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h452
theorem fact239 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h454 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition238
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact240 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact114 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact240 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact242 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic26 _ _ _ fact126 («conditional_rule.sum-scott» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact243 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic16 _ _ _ fact242 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact244 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact230 fact233 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact245 : SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact129 fact244 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact246 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic8 _ _ fact245 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact247 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact248 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition249 : Nonempty (CofiniteTopology ℕ) := by
  have h476 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h476
  have h475 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h476
    exact (inferInstance))
  exact h475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition250 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h478 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h478
theorem fact251 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h477 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h479 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic27 _ _ _ fact248 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact252 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact251 («conditional_rule.sum-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact253 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact252 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact254 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact255 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h486 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h487 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic31 _ _ _ fact254 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact256 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact257 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact256 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact258 : T0Space (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact259 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact260 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact258 fact259 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact261 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact142 fact260 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact262 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic8 _ _ fact261 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact263 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h500 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition238
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact264 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h503 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition238
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact265 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h508 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h509 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic32 _ _ _ _ _ fact247 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact266 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic3 _ _ fact266 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact268 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h514 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition238
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition269 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h519 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h519
theorem fact270 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h520 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h521 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact271 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact270 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact272 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact271 («conditional_rule.closed-extension-alexandrov-reflection» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact273 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h528 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h529 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact274 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact273 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact275 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact274 («conditional_rule.closed-extension-b-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact276 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic4 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact277 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h538 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h539 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact278 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact277 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact279 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact278 («conditional_rule.closed-extension-c-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact280 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition281 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h546 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h546
theorem fact282 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h547 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h548 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic5 _ _ _ _ _ fact280 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact283 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ _ _ fact282 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact284 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact283 («conditional_rule.closed-extension-coherent» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact285 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact286 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact287 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact288 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact285 fact287 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact289 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact290 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact291 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact7 fact290 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact292 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact288 fact291 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact293 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic8 _ _ fact292 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact294 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact295 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact294 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact296 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact297 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact296 fact215 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact298 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact10 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact299 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact297 fact298 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact300 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic8 _ _ fact299 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact301 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact302 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact301 fact232 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact303 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact11 fact130 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact304 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact302 fact303 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact305 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic8 _ _ fact304 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact306 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h587 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h588 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic31 _ _ _ fact111 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact307 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact306 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact308 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact307 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact309 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h595 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h596 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact310 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact309 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact311 : ¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact310 («conditional_rule.closed-extension-finite» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact312 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h603 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic12 _ _ fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact313 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact312 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact314 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact313 («conditional_rule.closed-extension-first-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition315 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h610 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  let : Nonempty TopologyByExample.PosetTwoZeros := h610
  have h611 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  let : Nonempty TopologyByExample.NatTopScottSpace := h611
  have h609 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition316 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h612 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition315
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h612
  have h608 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h608
theorem fact317 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h613 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition316
  propLogic13 _ («conditional_rule.closed-extension-not-kc-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact318 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact295 fact214 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact319 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact9 fact101 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact320 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact318 fact319 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact321 : LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic8 _ _ fact320 («conditional_rule.closed-extension-locally-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact322 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic14 _ _ fact280 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact323 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h628 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h629 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic9 _ _ _ fact322 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ _ _ fact323 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact325 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact324 («conditional_rule.closed-extension-noetherian» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact326 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h636 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h637 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic32 _ _ _ _ _ fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact327 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact326 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic16 _ _ _ fact327 («conditional_rule.closed-extension-scott» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact329 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h644 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic12 _ _ fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact330 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact329 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact331 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact330 («conditional_rule.closed-extension-second-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact332 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h651 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h652 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact333 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact332 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact334 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact333 («conditional_rule.closed-extension-sober» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact335 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h659 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h660 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic1 _ _ _ fact254 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact336 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ _ _ fact335 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact337 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact336 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact338 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact339 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact338 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact340 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact339 fact259 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact341 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact22 fact134 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact342 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact340 fact341 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact343 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic8 _ _ fact342 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact344 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h675 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition316
  propLogic13 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact345 : ¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h678 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition316
  propLogic13 _ («conditional_rule.closed-extension-not-t2» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact346 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h683 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  have _h684 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic32 _ _ _ _ _ fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact347 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact346 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact348 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic3 _ _ fact347 («conditional_rule.closed-extension-well-filtered» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact349 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h689 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition316
  propLogic13 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact350 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h693 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h694 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h693
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h694
  (by
    let X := ℝ
    let h_continuum := h693
    let h_uncountable := h694
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact351 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact350 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact352 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact353 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact355 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact356 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact353 fact355 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact357 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact358 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact359 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact360 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact361 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact362 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact359 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact363 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic10 _ _ fact362 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact364 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact363 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact365 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h716 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h717 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h716
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h717
  (by
    let X := ℝ
    let h_continuum := h716
    let h_uncountable := h717
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact366 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h719 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h720 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h719
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h720
  have h721 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h719
    let h_uncountable := h720
    exact (inferInstance))
  let : Infinite ℝ := h721
  (by
    let X := ℝ
    let h_continuum := h719
    let h_uncountable := h720
    let h_infinite := h721
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact367 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic109 _ _ _ _ fact352 fact365 fact366 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact368 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic14 _ _ fact350 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact369 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact370 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact371 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact372 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic53 _ _ _ fact371 fact351 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact373 : T0Space (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact352 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact374 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h736 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h737 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h736
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h737
  have h738 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h736
    let h_uncountable := h737
    exact (inferInstance))
  let : Infinite ℝ := h738
  (by
    let X := ℝ
    let h_continuum := h736
    let h_uncountable := h737
    let h_infinite := h738
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact375 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic14 _ _ fact374 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact376 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic38 _ _ _ fact373 fact375 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact377 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact378 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact379 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact380 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic101 _ _ fact379 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact381 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ _ _ fact377 fact378 fact380 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.CountableCoreExample.Point)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition382 : Nonempty TopologyByExample.CountableCoreExample.Point := by
  have h748 : Nonempty TopologyByExample.CountableCoreExample.Point := inferInstance
  exact h748
theorem fact383 : ¬(BaireSpace TopologyByExample.CountableCoreExample.Point) :=
  have _h749 : Nonempty TopologyByExample.CountableCoreExample.Point := condition382
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact384 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact385 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact386 : ¬(CompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact387 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact388 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact389 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact390 : ¬(DiscreteTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact391 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact392 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic14 _ _ fact391 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact393 : ¬(Finite TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact394 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic14 _ _ fact384 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact395 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic6 _ _ fact378 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact396 : ¬(T2Space TopologyByExample.CountableCoreExample.Point) :=
  propLogic14 _ _ fact394 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact397 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic38 _ _ _ fact389 fact387 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact398 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact399 : LocallyConnectedSpace ℕ :=
  propLogic10 _ _ fact398 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact400 : ZeroDimensionalSpace ℕ :=
  propLogic10 _ _ fact398 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact401 : AlexandrovDiscrete ℕ :=
  propLogic29 _ _ _ fact399 fact400 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact402 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact403 : BaireSpace ℕ :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact404 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic10 _ _ fact398 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact405 : T2Space ℕ :=
  propLogic10 _ _ fact404 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact406 : TopologyByExample.KCSpace ℕ :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact407 : TopologyByExample.CoherentSpace ℕ :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact408 : ¬(Finite ℕ) :=
  have h792 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h792
  (by
    let X := ℕ
    let h_infinite := h792
    exact (Infinite.not_finite))
theorem fact409 : ¬(CompactSpace ℕ) :=
  propLogic51 _ _ _ fact398 fact408 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact410 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact411 : LocallyCompactSpace ℕ :=
  propLogic48 _ _ _ fact399 fact410 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact412 : PrespectralSpace ℕ :=
  propLogic7 _ _ _ fact400 fact411 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact413 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic6 _ _ fact411 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact414 : Countable ℕ :=
  have h801 : Countable ℕ := inferInstance
  let : Countable ℕ := h801
  (by
    let X := ℕ
    let h_countable := h801
    exact (inferInstance))
theorem fact415 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic10 _ _ fact414 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact416 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact415 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact417 : T1Space ℕ :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact418 : TopologyByExample.DSpace ℕ :=
  propLogic6 _ _ fact417 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact419 : SecondCountableTopology ℕ :=
  propLogic10 _ _ fact410 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact420 : FirstCountableTopology ℕ :=
  propLogic6 _ _ fact419 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact421 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic14 _ _ fact409 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
theorem fact422 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic10 _ _ fact398 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact423 : TopologyByExample.SoberSpace ℕ :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact424 : T0Space ℕ :=
  propLogic10 _ _ fact422 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact425 : TopologyByExample.TDSpace ℕ :=
  propLogic48 _ _ _ fact424 fact401 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact426 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic10 _ _ fact406 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
theorem fact427 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact428 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact429 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact430 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic29 _ _ _ fact428 fact429 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact431 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact430 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact432 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact433 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact434 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact431 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact435 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact436 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact435 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact437 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact436 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact438 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact437 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact439 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h851 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h851
  have h852 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h851
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h852
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h851
    let h_infinite := h852
    exact (Infinite.not_finite))
theorem fact440 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic51 _ _ _ fact427 fact439 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact441 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact431 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact442 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact435 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact443 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact444 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic29 _ _ _ fact442 fact443 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact445 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact444 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact446 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h865 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h865
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h865
    exact (not_countable))
theorem fact447 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact436 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact448 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact447 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact449 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact435 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact450 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ fact440 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact451 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact427 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact452 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic37 _ _ _ fact434 fact448 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact453 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact451 fact446 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact454 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact436 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact455 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact451 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact456 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic48 _ _ _ fact455 fact430 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact457 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact437 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact458 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic3 _ _ fact31 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact459 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact458 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact460 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact461 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic3 _ _ fact44 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact462 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact461 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact463 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact464 : BaireSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact465 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact466 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic2 _ _ fact40 («conditional_rule.cofinite-point-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact467 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic12 _ _ fact466 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact468 : CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic4 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact469 : CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact468 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact470 : TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic8 _ _ fact38 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact471 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact470 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact472 : Countable (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic8 _ _ fact37 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact473 : Countable (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact472 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact474 : T1Space (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic8 _ _ fact26 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact475 : T1Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact474 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact476 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact477 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic14 _ _ fact460 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact478 : FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic36 _ _ _ _ fact37 fact52 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact479 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic40 _ _ _ fact474 fact478 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact480 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic14 _ _ fact467 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact481 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic14 _ _ fact467 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact482 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic56 _ _ _ _ fact473 fact479 fact459 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact483 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic38 _ _ _ fact470 fact458 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact484 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact483 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact485 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic0 _ _ fact484 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact486 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact487 : T0Space (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic8 _ _ fact66 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact488 : T0Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic21 _ _ fact487 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact489 : ¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic39 _ _ fact28 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact490 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic19 _ _ fact489 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))
theorem fact491 : ¬(TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic14 _ _ fact490 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact492 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic38 _ _ _ fact488 fact491 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
theorem fact493 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact494 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h960 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h960
  have h961 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h960
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h961
  have h962 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h960
    let h_nontrivial := h961
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h962
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h960
    let h_nontrivial := h961
    let h_nonempty := h962
    exact (inferInstance))
theorem fact495 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact493 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact496 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact494 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact497 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact496 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact498 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact495 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact499 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact500 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact495 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact501 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact502 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact501 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact503 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact504 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact505 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact502 fact504 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact506 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact493 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact507 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact506 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact508 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h986 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h986
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h986
    exact (not_countable))
theorem fact509 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact510 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic45 _ _ fact494 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact511 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact493 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact512 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic46 _ _ _ fact493 fact510 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact513 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ fact512 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact514 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact513 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact515 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic37 _ _ _ fact498 fact509 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact516 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact496 fact508 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact517 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact509 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact518 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic47 _ _ _ fact496 fact517 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact519 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic48 _ _ _ fact517 fact493 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact520 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic49 _ _ _ _ _ fact499 fact496 fact511 fact508 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact521 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact518 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact522 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ fact505 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact523 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact524 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact525 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact526 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic14 _ _ fact523 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact527 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic51 _ _ _ fact525 fact526 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact528 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact529 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact530 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact531 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact532 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact533 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic14 _ _ fact532 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact534 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact535 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact536 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact537 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact538 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact539 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic14 _ _ fact531 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact540 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact541 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact542 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact543 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact544 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic14 _ _ fact542 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact545 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic14 _ _ fact544 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact546 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic14 _ _ fact545 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact547 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic38 _ _ _ fact543 fact546 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact548 : T2Space TopologyByExample.MisraE0 := inferInstance
theorem fact549 : T1Space TopologyByExample.MisraE0 :=
  propLogic6 _ _ fact548 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem fact550 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem fact551 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic14 _ _ fact550 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact552 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
theorem fact553 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic50 _ _ _ fact549 fact552 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact554 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic6 _ _ fact548 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem fact555 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
theorem fact556 : T0Space TopologyByExample.MisraE0 :=
  propLogic10 _ _ fact555 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
theorem fact557 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
theorem fact558 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact559 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic38 _ _ _ fact556 fact558 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
theorem fact560 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic51 _ _ _ fact554 fact559 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
theorem fact561 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact560 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
theorem fact562 : BaireSpace TopologyByExample.MisraE0 :=
  propLogic6 _ _ fact555 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MisraE0)))
theorem fact563 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic6 _ _ fact549 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraE0)))
theorem fact564 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic53 _ _ _ fact563 fact553 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact565 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic6 _ _ fact554 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
theorem fact566 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact567 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact566 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
theorem fact568 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic6 _ _ fact548 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
theorem fact569 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic51 _ _ _ fact556 fact557 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact570 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic55 _ _ _ fact548 fact569 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
theorem fact571 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact572 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic25 _ _ _ fact568 fact571 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact573 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
theorem fact574 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic14 _ _ fact573 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
theorem fact575 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact574 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact576 : TopologyByExample.DSpace TopologyByExample.MisraE0 :=
  propLogic6 _ _ fact549 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraE0)))
theorem fact577 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraE0) :=
  propLogic14 _ _ fact573 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraE0)))
theorem fact578 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic52 _ _ _ fact548 fact577 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraE0)))
theorem fact579 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem fact580 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic121 _ _ _ _ fact579 fact549 fact552 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact581 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic14 _ _ fact567 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
theorem fact582 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic53 _ _ _ fact563 fact553 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact583 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact574 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact584 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0 :=
  propLogic10 _ _ fact554 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraE0)))
theorem fact585 : ¬(LocallyConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
theorem fact586 : ¬(LocallyPathConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic14 _ _ fact585 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact587 : ¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact586 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact588 : T2Space TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact589 : T1Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic6 _ _ fact588 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact590 : TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact591 : ¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic53 _ _ _ fact590 fact587 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact592 : ¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact593 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraSparse.EnumeratedLimit)) := not_not_intro TopologyByExample.MisraSparse.EnumeratedLimit.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition594 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h1114 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h1114
theorem fact595 : ¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  have _h1115 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition594
  propLogic0 _ _ fact593 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact596 : TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic6 _ _ fact588 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact597 : TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic6 _ _ fact596 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact598 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countablyParacompactSpace
theorem fact599 : ¬(CountablyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact600 : ¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact599 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact601 : TopologyByExample.PSpace TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact602 : ¬(DiscreteTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact585 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact603 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic122 _ _ _ _ fact601 fact589 fact602 (fun _ _ _ ↦ «conditional_rule.p-space-weakly-locally-compact-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact604 : ¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact603 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact605 : ¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact604 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact606 : TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic6 _ _ fact588 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact607 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic25 _ _ _ fact606 fact604 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact608 : ¬(∀ S : Set (Set TopologyByExample.MisraSparse.EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
theorem fact609 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic14 _ _ fact608 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact610 : ¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact609 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact611 : TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact612 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic14 _ _ fact608 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact613 : ¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic52 _ _ _ fact588 fact612 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact614 : ¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic121 _ _ _ _ fact601 fact589 fact602 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact615 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic14 _ _ fact600 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact616 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic53 _ _ _ fact590 fact587 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact617 : ¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact609 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact618 : T0Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact619 : ¬(T25Space TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_t25Space
theorem fact620 : ¬(TotallySeparatedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact619 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact621 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic10 _ _ fact596 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact622 : ¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic38 _ _ _ fact618 fact620 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact623 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact624 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1166 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1165 : T2Space TopologyByExample.OmegaOne := propLogic10 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact623 h1166
    exact h1165
theorem fact625 : T1Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact626 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact627 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact626 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact628 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact627 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact629 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOne) :=
  propLogic50 _ _ _ fact625 fact628 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact630 : TopologyByExample.TDSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact625 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOne)))
theorem fact631 : ¬(TopologyByExample.CSpace TopologyByExample.OmegaOne) :=
  propLogic53 _ _ _ fact630 fact629 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact632 : ¬(TopologyByExample.BSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact631 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOne)))
theorem fact633 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact634 : BaireSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact633 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OmegaOne)))
theorem fact635 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact636 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact635 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne)))
theorem fact637 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact638 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic37 _ _ _ fact633 fact625 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact639 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact640 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic110 _ _ _ _ fact624 fact638 fact639 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact641 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic29 _ _ _ fact624 fact639 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact642 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic29 _ _ _ fact641 fact639 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact643 : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact640 fact642 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
theorem fact644 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact642 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact645 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact646 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic14 _ _ fact645 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact647 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact646 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact648 : TopologyByExample.DSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact625 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OmegaOne)))
theorem fact649 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic14 _ _ fact637 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact650 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact651 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne) :=
  propLogic14 _ _ fact637 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact652 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) :=
  propLogic53 _ _ _ fact630 fact629 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact653 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact646 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact654 : TopologyByExample.SoberSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OmegaOne)))
theorem fact655 : T0Space TopologyByExample.OmegaOne :=
  propLogic10 _ _ fact633 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact656 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne :=
  propLogic10 _ _ fact635 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.OmegaOne)))
theorem fact657 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact658 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact657 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact659 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact660 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact659 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact661 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact660 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact662 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact663 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic37 _ _ _ fact660 fact662 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact664 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact663 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact665 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic29 _ _ _ fact661 fact664 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact666 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact667 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact666 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact668 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact666 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact669 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact670 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact671 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic98 _ _ _ _ fact670 fact666 fact669 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact672 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic14 _ _ fact669 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact673 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic53 _ _ _ fact666 fact672 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact674 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic37 _ _ _ fact660 fact662 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact675 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic14 _ _ fact657 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact676 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact677 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic14 _ _ fact676 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact678 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic14 _ _ fact677 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact679 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic14 _ _ fact671 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact680 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
theorem fact681 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic10 _ _ fact680 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact682 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
theorem fact683 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic10 _ _ fact681 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact684 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
theorem fact685 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact684 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact686 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact684 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact687 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact684 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact688 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic10 _ _ fact680 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact689 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact688 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact690 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
theorem fact691 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
theorem fact692 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic98 _ _ _ _ fact691 fact684 fact690 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact693 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
theorem fact694 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
theorem fact695 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic10 _ _ fact680 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact696 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic53 _ _ _ fact684 fact694 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact697 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
theorem fact698 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic123 _ _ _ _ fact691 fact684 fact690 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact699 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic55 _ _ _ fact691 fact693 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact700 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact701 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic48 _ _ _ fact691 fact680 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact702 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
theorem fact703 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic14 _ _ fact702 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact704 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic14 _ _ fact692 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact705 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1285 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1285
  (by
    let X := ℕ
    let h_infinite := h1285
    exact (inferInstance))
theorem fact706 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1287 : Countable ℕ := inferInstance
  let : Countable ℕ := h1287
  have h1288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1288
  (by
    let X := ℕ
    let h_countable := h1287
    let h_infinite := h1288
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact707 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ _ fact705 fact706 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact708 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact707 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact709 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact708 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact710 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic18 _ _ _ fact223 fact248 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact711 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact710 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact712 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact711 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact713 : Countable (CofiniteTopology ℕ) :=
  have h1302 : Countable ℕ := inferInstance
  let : Countable ℕ := h1302
  (by
    let X := ℕ
    let h_countable := h1302
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact714 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1304 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1304
  (by
    let X := ℕ
    let h_infinite := h1304
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact715 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic34 _ _ _ _ fact713 fact222 fact714 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact716 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1306 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic0 _ _ fact715 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact717 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact716 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact718 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact710 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact719 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact208 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact720 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact719 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact721 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact209 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact722 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact211 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact723 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact713 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact724 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact223 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact725 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact726 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic14 _ _ fact725 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact727 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact726 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact728 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact727 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact729 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact231 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact730 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1332 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic13 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact731 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact210 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic92 _ _ _ _ fact209 fact223 fact248 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact732 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact734 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact230 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact735 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact248 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact736 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact222 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact737 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact736 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact738 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact258 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact739 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1351 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic13 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact740 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1354 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic13 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact741 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact247 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact742 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1359 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic13 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact743 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact744 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact745 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact746 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic47 _ _ _ fact744 fact745 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact747 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ fact746 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact748 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ fact744 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact749 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact750 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact749 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact751 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic53 _ _ _ fact748 fact750 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact752 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic102 _ _ _ _ fact743 fact747 fact751 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact753 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact749 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact754 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ _ fact753 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact755 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic103 _ _ _ fact752 fact754 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact756 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact755 («conditional_rule.open-extension-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact757 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ fact743 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact758 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact746 fact750 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact759 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ _ fact757 fact758 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact760 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact761 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact760 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact762 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact763 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic47 _ _ _ fact762 fact745 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact764 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ fact763 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact765 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact749 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact766 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ _ _ fact764 fact765 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact767 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact766 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact768 : Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ fact744 («conditional_rule.open-extension-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact769 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ fact745 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact770 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ fact769 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact771 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic47 _ _ _ fact762 fact745 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact772 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic53 _ _ _ fact771 fact753 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact773 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact772 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact774 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact773 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact775 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact765 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact776 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact777 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic14 _ _ fact761 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact778 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ _ fact773 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact779 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact778 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact780 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact781 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ fact780 («conditional_rule.open-extension-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact782 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ fact745 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact783 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ fact782 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact784 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ fact745 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact785 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ fact784 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact786 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic70 _ _ _ _ fact768 fact776 fact777 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact787 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ fact764 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact788 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact789 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact790 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact791 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact790 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact792 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact789 fact791 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact793 : TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic86 _ _ _ fact788 fact792 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact794 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic8 _ _ fact793 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact795 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic4 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact796 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact797 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact798 : ¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic1 _ _ _ fact797 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact799 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic3 _ _ fact798 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact800 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact801 : SecondCountableTopology Bool :=
  propLogic10 _ _ fact800 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact802 : FirstCountableTopology Bool :=
  propLogic6 _ _ fact801 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact803 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact511 fact802 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact804 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact805 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact804 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact806 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact807 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact806 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact808 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact805 fact807 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact809 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic86 _ _ _ fact803 fact808 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact810 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic8 _ _ fact809 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact811 : Finite Bool :=
  have h1476 : Finite Bool := inferInstance
  let : Finite Bool := h1476
  (by
    let X := Bool
    let h_finite := h1476
    exact (inferInstance))
theorem fact812 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic10 _ _ fact811 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact813 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact515 fact812 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact814 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact815 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact816 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact814 fact815 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact817 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic86 _ _ _ fact813 fact816 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact818 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic8 _ _ fact817 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact819 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic44 _ _ _ fact516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact820 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic9 _ _ _ fact819 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact821 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic3 _ _ fact820 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact822 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact823 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic55 _ _ _ fact822 fact796 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact824 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact823 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact825 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact826 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic1 _ _ _ fact825 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact827 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic3 _ _ fact826 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact828 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact829 : TopologyByExample.ScatteredSpace Bool :=
  propLogic10 _ _ fact828 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact830 : T0Space Bool :=
  propLogic10 _ _ fact829 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact831 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact517 fact830 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact832 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact833 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact822 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact834 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic86 _ _ _ fact831 fact833 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact835 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic8 _ _ fact834 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact836 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact823 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact837 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic1 _ _ _ fact836 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact838 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic3 _ _ fact837 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact839 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic8 _ _ fact792 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact840 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic4 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact841 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic3 _ _ fact797 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact842 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic8 _ _ fact808 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact843 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic8 _ _ fact816 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact844 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact804 fact806 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact845 : SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic8 _ _ fact844 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact846 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic3 _ _ fact825 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact847 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic8 _ _ fact833 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact848 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic3 _ _ fact836 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact849 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact850 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact851 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact852 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic17 _ _ _ _ fact849 fact850 fact851 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact853 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact854 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact853 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact855 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact854 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact856 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact857 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic37 _ _ _ fact854 fact856 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact858 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact857 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact859 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic29 _ _ _ fact855 fact858 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact860 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact861 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact862 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact853 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact863 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ fact855 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact864 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic14 _ _ fact851 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact865 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ fact850 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact866 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact867 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic14 _ _ fact866 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact868 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic14 _ _ fact867 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact869 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic0 _ _ fact868 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact870 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact871 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic37 _ _ _ fact854 fact856 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact872 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic14 _ _ fact867 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact873 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic14 _ _ fact872 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact874 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic38 _ _ _ fact849 fact873 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact875 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact876 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact877 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact876 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact878 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic50 _ _ _ fact875 fact877 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition879 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1577 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1577
theorem fact880 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1578 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1579 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact878 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact881 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact882 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact881 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact883 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1585 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact882 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact884 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact885 : ¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1588 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1589 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic108 _ _ _ _ _ _ _ fact884 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact886 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1592 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1593 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact881 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact887 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact888 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1596 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1597 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic90 _ _ _ _ _ fact887 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact889 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact890 : CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact889 fact290 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact891 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact892 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact893 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact891 fact892 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact894 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic10 _ _ fact891 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact895 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact894 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact896 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact895 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact897 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact898 : ¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1612 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1613 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact897 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact899 : ¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1616 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1617 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic31 _ _ _ fact111 («conditional_rule.product-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact900 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic14 _ _ fact897 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact901 : ¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1622 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1623 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact900 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact902 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact903 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact902 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact904 : FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact903 fact119 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact905 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic14 _ _ fact887 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact906 : ¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1632 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1633 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic69 _ _ _ fact905 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact907 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact894 fact101 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact908 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact909 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1638 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1639 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact908 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact910 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact911 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1642 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1643 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic32 _ _ _ _ _ fact910 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact912 : SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact902 fact131 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact913 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1648 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1649 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic31 _ _ _ fact136 («conditional_rule.product-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact914 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact875 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact915 : TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact914 fact139 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact916 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact875 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact917 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact916 fact134 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact918 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact919 : ¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1660 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1661 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic31 _ _ _ fact918 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact920 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic14 _ _ fact905 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact921 : ¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1666 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1667 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact920 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact922 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1670 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1671 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic67 _ _ _ _ _ fact135 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact923 : ¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1674 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition879
  have _h1675 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic27 _ _ _ fact876 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact924 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1679 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1679
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact925 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact926 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact925 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact927 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact925 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact928 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact927 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact929 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact930 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic37 _ _ _ fact928 fact929 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact931 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact930 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition932 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1691 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1692 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1691
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1692
  have h1690 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1691
    let h_nonempty := h1692
    exact (inferInstance))
  exact h1690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition933 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1694 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1694
theorem fact934 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1693 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1695 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic72 _ _ _ _ _ _ _ fact924 fact926 fact931 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact935 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact936 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact935 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact937 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact936 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact938 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic29 _ _ _ fact937 fact928 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact939 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact940 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1705 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1706 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic66 _ _ _ _ _ fact939 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact941 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1710 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1710
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact942 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact943 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic29 _ _ _ fact941 fact942 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact944 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact935 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact945 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact944 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact946 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact926 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact947 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic29 _ _ _ fact945 fact946 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact948 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1723 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1723
  have h1724 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1723
    let h_countable_bounded := h1724
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact949 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact950 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1726 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic27 _ _ _ fact949 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact951 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact952 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1730 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1731 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic27 _ _ _ fact951 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact954 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact953 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact955 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1736 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic27 _ _ _ fact954 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact956 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact935 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact957 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact925 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact958 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic29 _ _ _ fact956 fact957 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact959 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact960 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic55 _ _ _ fact959 fact951 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact961 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact962 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1751 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1752 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic69 _ _ _ fact961 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact963 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic29 _ _ _ fact944 fact926 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact964 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic14 _ _ fact939 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact965 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1759 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1760 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic31 _ _ _ fact964 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact966 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1763 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1764 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic32 _ _ _ _ _ fact953 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact967 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact968 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic12 _ _ fact967 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact969 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact970 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1774 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic27 _ _ _ fact969 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact971 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact972 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic29 _ _ _ fact959 fact971 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact973 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact951 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact974 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1782 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1783 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic27 _ _ _ fact973 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact975 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact973 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact976 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1788 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1789 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic27 _ _ _ fact975 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact977 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1792 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic32 _ _ _ _ _ fact960 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact978 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact979 : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic98 _ _ _ _ fact959 fact978 fact949 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact980 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact979 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact981 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1801 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic27 _ _ _ fact980 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact982 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact983 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact982 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition984 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1808 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1808
theorem fact985 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1807 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1809 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact983 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact986 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact987 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact988 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1814 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1815 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact987 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact989 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact990 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact989 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact991 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic10 _ _ fact990 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact992 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact993 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic10 _ _ fact992 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact994 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h1824 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1825 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic72 _ _ _ _ _ _ _ fact924 fact991 fact993 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact995 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1828 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1829 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact986 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact996 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact997 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact996 fact989 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact998 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ fact997 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact999 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact989 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1000 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact941 fact999 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1001 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact996 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1002 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1001 fact990 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1003 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact991 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1004 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact945 fact1003 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1005 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1848 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1849 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact949 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1006 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1852 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1853 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact951 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1007 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1856 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1857 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact954 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1008 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1860 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  propLogic12 _ _ fact982 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1009 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1863 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1864 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic69 _ _ _ fact961 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1010 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact944 fact991 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1011 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1869 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1870 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic32 _ _ _ _ _ fact953 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1012 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1873 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic12 _ _ fact967 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1013 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1876 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1877 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact969 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1014 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact1015 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1880 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1881 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact1014 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1016 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact1017 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact959 fact1016 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1018 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1886 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1887 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact973 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1019 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1890 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1891 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact975 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1894 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1895 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic32 _ _ _ _ _ fact960 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1021 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1898 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition932
  have _h1899 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact980 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1022 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1902 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1903 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact708 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1023 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1906 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1907 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact711 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1024 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1910 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1911 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic65 _ _ _ _ _ _ _ fact716 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1025 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1914 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1915 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact710 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1026 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact208 fact989 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1027 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ fact1026 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1028 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1029 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1028 fact999 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1030 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact209 fact990 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1031 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact211 fact1003 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1032 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact1033 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1929 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1930 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact1032 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1034 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic29 _ _ _ fact1016 fact993 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1035 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact223 fact1034 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1036 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1937 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1938 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact727 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1037 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1941 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic12 _ _ fact982 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1038 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1039 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1946 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1947 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic69 _ _ _ fact1038 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1040 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact210 fact991 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1952 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1953 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic32 _ _ _ _ _ fact732 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1042 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic14 _ _ fact982 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1043 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1958 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic12 _ _ fact1042 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1044 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1961 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1962 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact248 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1045 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1965 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1966 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact1014 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1046 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact258 fact1016 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1047 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic14 _ _ fact1014 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1048 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1973 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1974 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact1047 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1049 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1978 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1978
  (by
    let X := ℕ
    let h_infinite := h1978
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1050 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1979 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1980 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact1049 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1051 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1983 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1984 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic32 _ _ _ _ _ fact247 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1052 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1053 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1988 : Nonempty (CofiniteTopology ℕ) := condition249
  propLogic107 _ _ _ _ _ _ fact1028 fact230 fact222 fact714 fact1052 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1054 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1990 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h1991 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact1053 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1055 : AlexandrovDiscrete Bool :=
  propLogic6 _ _ fact811 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact1056 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact493 fact1055 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1057 : AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1056 fact925 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1058 : TopologyByExample.BSpace Bool :=
  propLogic10 _ _ fact1055 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact1059 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact495 fact1058 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1060 : TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1059 fact927 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1061 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic6 _ _ fact828 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact1062 : BaireSpace Bool :=
  propLogic6 _ _ fact1061 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact1063 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact497 fact1062 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1064 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h2013 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h2013
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1065 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h2014 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition1064
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2014
  have h2012 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h2012
theorem fact1066 : BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h2015 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2016 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic75 _ _ _ _ _ _ _ fact1063 fact926 fact931 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1067 : TopologyByExample.CSpace Bool :=
  propLogic10 _ _ fact1058 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact1068 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact498 fact1067 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1069 : TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1068 fact928 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1070 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2025 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic76 _ _ _ _ _ fact939 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1071 : CompactSpace Bool :=
  propLogic6 _ _ fact811 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact1072 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact499 fact1071 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1073 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1072 fact942 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1074 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic10 _ _ fact811 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact1075 : PrespectralSpace Bool :=
  propLogic6 _ _ fact1074 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact1076 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact500 fact1075 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1077 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact927 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1078 : PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1076 fact1077 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1079 : LocallyCompactSpace Bool :=
  propLogic10 _ _ fact1055 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact1080 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic6 _ _ fact1079 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact1081 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact507 fact1080 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1082 : TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1081 fact946 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1083 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic44 _ _ _ fact508 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1084 : ¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2055 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2056 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic9 _ _ _ fact1083 («conditional_rule.product-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1085 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
theorem fact1086 : TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1085 fact929 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
theorem fact1088 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic0 _ _ fact1087 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
theorem fact1089 : ¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2063 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2064 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic9 _ _ _ fact1088 («conditional_rule.product-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1090 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact803 fact957 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1091 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic44 _ _ _ fact514 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1092 : ¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2071 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2072 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic124 _ _ _ fact1091 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1093 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact506 fact1079 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1094 : LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1093 fact926 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1095 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2079 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic9 _ _ _ fact1087 («conditional_rule.product-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1096 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic37 _ _ _ fact1069 fact1086 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1097 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2085 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic12 _ _ fact819 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1098 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic10 _ _ fact828 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1099 : T2Space Bool :=
  propLogic10 _ _ fact1098 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1100 : TopologyByExample.SoberSpace Bool :=
  propLogic6 _ _ fact1099 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact1101 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact518 fact1100 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1102 : TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1101 fact930 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1103 : TopologyByExample.TDSpace Bool :=
  propLogic48 _ _ _ fact830 fact1055 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact1104 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact519 fact1103 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1105 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic48 _ _ _ fact971 fact925 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1106 : TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1104 fact1105 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1107 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact831 fact971 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1108 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic44 _ _ _ fact512 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1109 : ¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2110 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2111 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic9 _ _ _ fact1108 («conditional_rule.product-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1110 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic44 _ _ _ fact520 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1111 : ¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2116 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2117 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic9 _ _ _ fact1110 («conditional_rule.product-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1112 : TopologyByExample.KCSpace Bool :=
  propLogic6 _ _ fact1099 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact1113 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic10 _ _ fact1112 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact1114 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic43 _ _ _ fact521 fact1113 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1115 : TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic7 _ _ _ fact1114 fact931 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1116 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic44 _ _ _ fact522 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1117 : ¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2130 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1065
  have _h2131 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition933
  propLogic9 _ _ _ fact1116 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1118 : ¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2134 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition76
  have _h2135 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic31 _ _ _ fact918 («conditional_rule.product-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1119 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1120 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h2140 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2141 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic72 _ _ _ _ _ _ _ fact1119 fact991 fact993 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1121 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2144 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2145 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic90 _ _ _ _ _ fact280 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1122 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact294 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1123 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact1122 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1124 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1123 fact990 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1125 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact296 fact1003 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1126 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact1127 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1126 fact1034 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1128 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2158 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  propLogic12 _ _ fact982 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1129 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic14 _ _ fact280 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1130 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2163 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2164 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic69 _ _ _ fact1129 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1131 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact295 fact991 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1132 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact338 fact339 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1133 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1132 fact992 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1134 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2173 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2174 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic31 _ _ _ fact1014 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1135 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact339 fact1016 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1136 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1137 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1138 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic14 _ _ fact1137 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1139 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic70 _ _ _ _ fact301 fact1136 fact1138 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1140 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2183 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2184 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact1139 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1141 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic14 _ _ fact1129 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1142 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2189 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2190 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact1141 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1143 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact1132 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1144 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1143 fact993 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1145 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1146 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact1145 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1147 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic46 _ _ _ fact1146 fact1138 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1148 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2201 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2202 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic27 _ _ _ fact1147 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1149 : Nonempty TopologyByExample.Telophase := by
  have h2205 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2205
theorem fact1150 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2206 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2207 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic1 _ _ _ fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1151 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2210 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2211 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic1 _ _ _ fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1152 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2214 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2215 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic1 _ _ _ fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1153 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact1154 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2218 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2219 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic5 _ _ _ _ _ fact1153 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1155 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact1156 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic7 _ _ _ fact1155 fact7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1157 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact1158 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2224 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2225 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic9 _ _ _ fact1157 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1159 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact1160 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact1159 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact1161 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic7 _ _ _ fact1160 fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1162 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact1163 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact1162 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact1164 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact1165 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic11 _ _ _ fact1163 fact1164 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact1166 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2236 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic9 _ _ _ fact1165 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1167 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact1168 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact1167 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact1169 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic7 _ _ _ fact1168 fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1170 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2244 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2245 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic1 _ _ _ fact14 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1171 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2248 : Nonempty TopologyByExample.Telophase := condition1149
  propLogic12 _ _ fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic14 _ _ fact1153 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2253 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2254 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic9 _ _ _ fact1172 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1174 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2257 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2258 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic15 _ _ _ _ _ fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1175 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2261 : Nonempty TopologyByExample.Telophase := condition1149
  propLogic12 _ _ fact19 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1176 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2264 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2265 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic1 _ _ _ fact20 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1177 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact1167 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact1178 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic7 _ _ _ fact1177 fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1179 : T0Space TopologyByExample.Telophase :=
  propLogic6 _ _ fact1167 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact1180 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic7 _ _ _ fact1179 fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1181 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2276 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition269
  propLogic15 _ _ _ _ _ fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1182 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic25 _ _ _ fact259 fact254 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1183 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2282 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2283 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic1 _ _ _ fact1182 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1184 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact1157 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1185 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2288 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2289 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic9 _ _ _ fact1184 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1186 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1187 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic37 _ _ _ fact213 fact224 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1188 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact1187 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1189 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h2296 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2297 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic75 _ _ _ _ _ _ _ fact1186 fact214 fact1188 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1190 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact1184 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact1191 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic53 _ _ _ fact1177 fact1190 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1192 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2304 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2305 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic9 _ _ _ fact1191 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1193 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2308 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2309 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic5 _ _ _ _ _ fact1153 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1194 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1155 fact287 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1195 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2314 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2315 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic9 _ _ _ fact1157 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1196 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1160 fact215 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1197 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2320 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2321 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic9 _ _ _ fact1165 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1198 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1168 fact224 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1199 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1200 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2326 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2327 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic1 _ _ _ fact1199 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1201 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact1202 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic6 _ _ fact1201 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact1203 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1202 fact234 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1204 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic53 _ _ _ fact286 fact1199 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1205 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2336 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2337 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic77 _ _ _ fact1204 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1206 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1159 fact214 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1207 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2342 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2343 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic9 _ _ _ fact1172 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1208 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic53 _ _ _ fact1177 fact1190 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1209 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2348 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2349 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic78 _ _ _ _ _ fact1208 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1210 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1201 fact233 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1211 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact1212 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1211 fact1187 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1213 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2356 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2357 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic1 _ _ _ fact254 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1214 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1179 fact259 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1215 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic14 _ _ fact254 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1216 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2364 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2365 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic1 _ _ _ fact1215 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1217 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic14 _ _ fact1215 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1218 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2370 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2371 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic1 _ _ _ fact1217 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1219 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic10 _ _ fact1211 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1220 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ _ fact1219 fact1188 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1221 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic14 _ _ fact1217 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1222 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic38 _ _ _ fact259 fact1221 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1223 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2382 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2383 : Nonempty TopologyByExample.NatTopScottSpace := condition250
  propLogic1 _ _ _ fact1222 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1224 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h2386 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2387 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic75 _ _ _ _ _ _ _ fact1186 fact991 fact993 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1225 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2390 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2391 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic5 _ _ _ _ _ fact1153 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1226 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2394 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2395 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic1 _ _ _ fact1032 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1227 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic7 _ _ _ fact1168 fact1034 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1228 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact1229 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic53 _ _ _ fact989 fact1228 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1230 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2402 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2403 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic77 _ _ _ fact1229 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1231 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic7 _ _ _ fact1211 fact992 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1232 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2408 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2409 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic1 _ _ _ fact1014 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1233 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic7 _ _ _ fact1179 fact1016 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1234 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2414 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2415 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic1 _ _ _ fact1047 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1235 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic14 _ _ fact1047 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1236 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2420 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2421 : Nonempty TopologyByExample.SpecRealSpace := condition984
  propLogic1 _ _ _ fact1235 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1237 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic7 _ _ _ fact1219 fact993 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1238 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
theorem fact1239 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
theorem fact1240 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
theorem fact1241 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic10 _ _ fact1238 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
theorem fact1242 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ fact1241 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
theorem fact1243 : Finite TopologyByExample.Pseudocircle := inferInstance
theorem fact1244 : Countable TopologyByExample.Pseudocircle :=
  propLogic6 _ _ fact1243 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
theorem fact1245 : T0Space TopologyByExample.Pseudocircle := inferInstance
theorem fact1246 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic47 _ _ _ fact1243 fact1245 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
theorem fact1247 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic10 _ _ fact1246 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
theorem fact1248 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic29 _ _ _ fact1245 fact1247 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
theorem fact1249 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic47 _ _ _ fact1243 fact1245 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
theorem fact1250 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic14 _ _ fact1239 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
theorem fact1251 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic48 _ _ _ fact1245 fact1238 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
theorem fact1252 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic46 _ _ _ fact1240 fact1250 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
theorem fact1253 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic11 _ _ _ fact1249 fact1252 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
theorem fact1254 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1255 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1254 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1256 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1255 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1257 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1258 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact1259 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2452 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2452
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1260 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact1257 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1261 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1260 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1262 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1263 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ _ fact1262 fact1257 fact1255 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1264 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h2461 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h2461
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact1265 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1264 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1266 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1267 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic50 _ _ _ fact1266 fact1264 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1268 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2468 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2468
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1269 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1268 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1270 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1271 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact1270 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1272 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic14 _ _ fact1254 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1273 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic99 _ _ _ _ fact1262 fact1260 fact1254 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1274 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1273 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1275 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ _ fact1257 fact1256 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1276 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ _ fact1271 fact1265 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1277 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic11 _ _ _ fact1262 fact1276 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1278 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic7 _ _ _ fact1155 fact290 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1279 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact1072 fact1278 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1280 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic7 _ _ _ fact1160 fact102 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1281 : TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact1081 fact1280 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1282 : ¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ _ _ fact1083 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1283 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2497 : Nonempty TopologyByExample.Telophase := condition1149
  have _h2498 : Nonempty TopologyByExample.NatUpperSpace := condition77
  propLogic1 _ _ _ fact111 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1284 : ¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact1283 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1285 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic7 _ _ _ fact1202 fact119 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1286 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact803 fact1285 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1287 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ _ _ fact819 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1288 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic7 _ _ _ fact1177 fact139 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1289 : TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact1104 fact1288 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1290 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic7 _ _ _ fact1179 fact134 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1291 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact831 fact1290 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1292 : ¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ _ _ fact1108 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1293 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact884 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1294 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact1295 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact1294 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1296 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact1295 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1297 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1296 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1298 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact1299 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1298 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1300 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1299 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1301 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1300 fact892 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1302 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1298 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1303 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact1302 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1304 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1303 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1305 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact111 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1306 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ fact1296 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1307 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1306 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1308 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1298 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1309 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1308 fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1310 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1311 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ fact1294 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1312 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact1311 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1313 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic46 _ _ _ fact1310 fact1312 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1314 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic54 _ _ _ fact1300 fact1313 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1315 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1314 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1316 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1302 fact101 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1317 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ fact1296 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1318 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1317 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1319 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1299 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1320 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1321 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic37 _ _ _ fact1319 fact1320 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1322 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1323 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1321 fact1322 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1324 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1325 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic37 _ _ _ fact1324 fact1308 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1326 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1325 fact131 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1327 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact136 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1328 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact1329 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1328 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1330 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1329 fact134 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1331 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1332 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ fact1331 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1333 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic46 _ _ _ fact1310 fact1332 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1334 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact1328 fact1333 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1335 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1334 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1336 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1337 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic37 _ _ _ fact1310 fact1324 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1338 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ _ fact1337 fact1311 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1339 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic55 _ _ _ fact1336 fact1338 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1340 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1339 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1341 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1342 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1343 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic31 _ _ _ fact852 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1344 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1299 fact853 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1345 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1319 fact854 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1346 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact1347 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1346 fact860 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1348 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1296 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1349 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1300 fact862 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1350 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1303 fact863 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1351 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic31 _ _ _ fact851 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1352 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1306 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1353 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1308 fact865 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1354 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1314 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1355 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1302 fact855 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1317 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1357 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1325 fact850 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1358 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic31 _ _ _ fact866 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1359 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic68 _ _ _ fact1329 fact849 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1360 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1334 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1361 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1339 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1362 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1363 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1364 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2641 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2640 : T2Space TopologyByExample.OpenLongRay := propLogic10 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1363 h2641
    exact h2640
theorem fact1365 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1364 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact1366 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1367 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic29 _ _ _ fact1364 fact1366 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1368 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic29 _ _ _ fact1367 fact1366 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1369 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1368 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1370 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic104 _ _ _ _ fact1365 fact1369 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1371 : TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact1370 fact103 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1372 : ¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact112 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1373 : T1Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1364 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1374 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ fact1373 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1375 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact1374 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1376 : TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact1375 fact140 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1377 : T0Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1373 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1378 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ fact1377 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1379 : T0Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic86 _ _ _ fact1378 fact143 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1380 : ¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ _ fact1118 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1381 : BaireSpace TopologyByExample.NatTopScottSpace :=
  propLogic29 _ _ _ fact214 fact1188 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1382 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1383 : BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic68 _ _ _ fact1381 fact1382 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1384 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact286 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1385 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1386 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1385 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1387 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic68 _ _ _ fact1384 fact1386 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1388 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1389 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic68 _ _ _ fact232 fact1388 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1390 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1391 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic31 _ _ _ fact1390 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1392 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1393 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact1392 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1394 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic68 _ _ _ fact234 fact1393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1395 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic27 _ _ _ fact1204 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1396 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic37 _ _ _ fact1388 fact1393 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1397 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic68 _ _ _ fact233 fact1396 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1398 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1399 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic55 _ _ _ fact1398 fact1390 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1400 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1399 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1401 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic31 _ _ _ fact1400 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1402 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic27 _ _ _ fact254 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1403 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic68 _ _ _ fact259 fact1398 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1404 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic27 _ _ _ fact1215 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1405 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic27 _ _ _ fact1217 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic31 _ _ _ fact1399 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1407 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic27 _ _ _ fact1222 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1408 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1182 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1409 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact100 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1410 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact212 fact1409 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1411 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact884 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1412 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact1409 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1413 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact213 fact1412 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1414 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1415 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1384 fact1414 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1416 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact287 fact290 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1417 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact212 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1418 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1417 fact892 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1419 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact215 fact102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1420 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact232 fact130 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1421 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact111 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1422 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact234 fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1423 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1204 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1424 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact214 fact101 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1425 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic37 _ _ _ fact213 fact224 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1426 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact1425 fact1322 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1427 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact233 fact131 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1428 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact136 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1429 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact254 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1430 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic68 _ _ _ fact259 fact134 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1431 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1215 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1432 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1217 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1433 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic31 _ _ _ fact135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1434 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact1222 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1435 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1436 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1435 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1437 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1438 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic37 _ _ _ fact1435 fact1437 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1439 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1438 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1440 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2774 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2774
theorem fact1441 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2773 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2775 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1440
  propLogic72 _ _ _ _ _ _ _ fact1119 fact1436 fact1439 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1442 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic86 _ _ _ fact1382 fact1441 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1443 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2780 : Nonempty TopologyByExample.PosetTwoZeros := condition281
  have _h2781 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1440
  propLogic90 _ _ _ _ _ fact280 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1444 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic1 _ _ _ fact1443 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1445 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1385 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1446 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1447 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic29 _ _ _ fact285 fact1446 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1448 : CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic86 _ _ _ fact1445 fact1447 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1449 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic9 _ _ _ fact1390 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1450 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact294 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1451 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1452 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1451 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1453 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic29 _ _ _ fact1450 fact1452 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1454 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic86 _ _ _ fact1393 fact1453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1455 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1456 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact1122 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1457 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic29 _ _ _ fact1456 fact1435 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1458 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic29 _ _ _ fact1126 fact1437 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1459 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1457 fact1458 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1460 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic86 _ _ _ fact1455 fact1459 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1461 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic37 _ _ _ fact301 fact1450 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1462 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic29 _ _ _ fact1461 fact1451 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1463 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic86 _ _ _ fact1396 fact1462 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1464 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic9 _ _ _ fact1400 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1465 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1466 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic29 _ _ _ fact339 fact1465 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1467 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic86 _ _ _ fact1398 fact1466 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1468 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic9 _ _ _ fact1399 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1469 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1470 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic25 _ _ _ fact832 fact1469 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1471 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1470 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1472 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1473 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact1472 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1474 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1473 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1475 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact884 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1476 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1472 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1477 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact1414 fact791 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1478 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact790 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1479 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact290 fact1478 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1480 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact790 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1481 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact892 fact1480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1482 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic10 _ _ fact1480 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1483 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact1482 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1484 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact102 fact1483 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1485 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact111 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1486 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact119 fact807 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1487 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact101 fact1482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1488 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact1322 fact815 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1489 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact131 fact806 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1490 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact136 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1491 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1469 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1492 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact134 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1493 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1494 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact524 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1495 : ¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1494 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1496 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact528 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1497 : ¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1496 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1498 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic4 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1499 : BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic86 _ _ _ fact682 fact1498 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1500 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact527 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1501 : ¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1500 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1502 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic21 _ _ fact530 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1503 : TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic86 _ _ _ fact685 fact1502 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1504 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact534 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1505 : ¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1504 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1506 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact532 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1507 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1506 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1508 : ¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic9 _ _ _ fact690 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1509 : ¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic9 _ _ _ fact693 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1510 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact536 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1511 : ¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1510 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1512 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact523 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1513 : ¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1512 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1514 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact533 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1515 : ¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1514 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact539 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1516 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1518 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic22 _ _ _ fact540 fact535 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1519 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic86 _ _ _ fact697 fact1518 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1520 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact526 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1521 : ¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1520 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1522 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact541 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1523 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1522 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1524 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1525 : ¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1524 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1526 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic21 _ _ fact543 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1527 : T0Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic86 _ _ _ fact691 fact1526 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1528 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic19 _ _ fact537 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic1 _ _ _ fact1528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact1530 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
theorem fact1531 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact1530 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
theorem fact1532 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
theorem fact1533 : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact1532 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact1534 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic52 _ _ _ fact1531 fact1533 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
theorem fact1535 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic14 _ _ fact1534 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
theorem fact1536 : ¬(LocallyPathConnectedSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic12 _ _ fact1535 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
theorem fact1537 : ¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic0 _ _ fact1536 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1538 : ¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1537 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1539 : SecondCountableTopology TopologyByExample.ErdosSpace := inferInstance
theorem fact1540 : LindelofSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact1539 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosSpace)))
theorem fact1541 : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
theorem fact1542 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic46 _ _ _ fact1540 fact1541 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1543 : ¬(LocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact1542 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1544 : ¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic58 _ _ _ _ _ _ _ _ _ _ fact1543 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
theorem fact1545 : ¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic0 _ _ fact1544 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1546 : ¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic0 _ _ fact1545 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1547 : ¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1546 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1548 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) := TopologyByExample.ErdosSpace.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1549 : Nonempty TopologyByExample.ErdosSpace := by
  have h2973 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h2973
theorem fact1550 : ¬(BaireSpace TopologyByExample.ErdosSpace) :=
  have _h2974 : Nonempty TopologyByExample.ErdosSpace := condition1549
  propLogic0 _ _ fact1548 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ErdosSpace)))
theorem fact1551 : ¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic59 _ _ _ _ _ _ _ _ _ _ fact1550 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
theorem fact1552 : ¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1551 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1553 : ¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1545 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1554 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact1555 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic60 _ _ _ _ _ _ _ _ _ _ fact1554 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1556 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
theorem fact1557 : T2Space TopologyByExample.ErdosSpace :=
  propLogic10 _ _ fact1556 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
theorem fact1558 : TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic60 _ _ _ _ _ _ _ _ _ _ fact1557 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
theorem fact1559 : TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic86 _ _ _ fact1555 fact1558 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1560 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact1561 : CompactSpace (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic4 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1562 : CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic86 _ _ _ fact1560 fact1561 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1563 : ¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic0 _ _ fact1544 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1564 : ¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1563 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1565 : TopologyByExample.SoberSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact1557 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ErdosSpace)))
theorem fact1566 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic25 _ _ _ fact1565 fact1543 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1567 : ¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic61 _ _ _ _ fact1566 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1568 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1567 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1569 : ¬(Countable TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact1541 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1570 : ¬(Countable (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic19 _ _ fact1569 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
theorem fact1571 : ¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1570 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1572 : T1Space TopologyByExample.ArensFort :=
  propLogic6 _ _ fact1554 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1573 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic21 _ _ fact1572 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1574 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact1573 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1575 : T1Space TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact1557 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
theorem fact1576 : T1Space (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic21 _ _ fact1575 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
theorem fact1577 : TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic6 _ _ fact1576 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1578 : TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic86 _ _ _ fact1574 fact1577 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1579 : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact1541 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1580 : ¬(Finite TopologyByExample.ErdosSpace) :=
  propLogic14 _ _ fact1579 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1581 : ¬(Finite (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic19 _ _ fact1580 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
theorem fact1582 : ¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1581 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1583 : FirstCountableTopology TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact1539 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosSpace)))
theorem fact1584 : TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic62 _ _ _ _ _ _ _ _ _ _ fact1557 fact1583 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
theorem fact1585 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic10 _ _ fact1584 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1586 : ¬(T2Space (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic63 _ _ _ fact1542 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
theorem fact1587 : ¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic50 _ _ _ fact1585 fact1586 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1588 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1587 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1589 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact1590 : ¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic9 _ _ _ fact1589 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1591 : ¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1544 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1592 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace) :=
  propLogic14 _ _ fact1579 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact1593 : ¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic12 _ _ fact1592 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
theorem fact1594 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1593 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1595 : TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic6 _ _ fact1576 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1596 : ¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic53 _ _ _ fact1595 fact1537 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1597 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1596 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1598 : ¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic14 _ _ fact1587 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1599 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1598 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1600 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact1573 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1601 : TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic86 _ _ _ fact1600 fact1595 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1602 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact1603 : T0Space TopologyByExample.ArensFort :=
  propLogic10 _ _ fact1602 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1604 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic21 _ _ fact1603 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1605 : T0Space TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact1575 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
theorem fact1606 : T0Space (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic21 _ _ fact1605 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
theorem fact1607 : T0Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic86 _ _ _ fact1604 fact1606 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1608 : T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic86 _ _ _ fact1573 fact1576 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1609 : ¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1586 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1610 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic64 _ _ _ _ _ _ _ _ _ _ fact1554 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1611 : TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace)) :=
  propLogic64 _ _ _ _ _ _ _ _ _ _ fact1557 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
theorem fact1612 : TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic86 _ _ _ fact1610 fact1611 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1613 : ¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace))) :=
  propLogic12 _ _ fact1532 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact1614 : ¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) :=
  propLogic1 _ _ _ fact1613 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (OnePoint (TopologyByExample.ErdosSpace))))
theorem fact1615 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic104 _ _ _ _ fact406 fact413 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact1616 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic119 _ _ _ fact1615 fact413 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1617 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic68 _ _ _ fact1616 fact1261 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1618 : Countable (OnePoint ℕ) :=
  propLogic21 _ _ fact414 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact1619 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic119 _ _ _ fact1618 fact414 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1620 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic68 _ _ _ fact1619 fact1262 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1621 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic31 _ _ _ fact1263 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1622 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic31 _ _ _ fact1275 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1623 : T0Space (OnePoint ℕ) :=
  propLogic21 _ _ fact424 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact1624 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic119 _ _ _ fact1623 fact424 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1625 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic68 _ _ _ fact1624 fact1266 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1626 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic27 _ _ _ fact280 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1627 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic28 _ _ _ fact1626 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1628 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic26 _ _ _ fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1629 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact1450 fact807 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1630 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact805 fact1629 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1631 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic37 _ _ _ fact1456 fact1126 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1632 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact1631 fact815 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1633 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact814 fact1632 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1634 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact1461 fact806 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1635 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact804 fact1634 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1636 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic26 _ _ _ fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1637 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic68 _ _ _ fact339 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1638 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact822 fact1637 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1639 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic26 _ _ _ fact823 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1640 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic29 _ _ _ fact1436 fact1439 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1641 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic86 _ _ _ fact433 fact1640 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1642 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1643 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic86 _ _ _ fact1642 fact1382 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1644 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic86 _ _ _ fact1641 fact1643 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1645 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1646 : TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic86 _ _ _ fact438 fact1645 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1647 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic86 _ _ _ fact791 fact1386 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1648 : TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic86 _ _ _ fact1646 fact1647 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1649 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic1 _ _ _ fact1390 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1650 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic1 _ _ _ fact1649 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1651 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic86 _ _ _ fact449 fact1452 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1652 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic86 _ _ _ fact807 fact1393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1653 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic86 _ _ _ fact1651 fact1652 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1654 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic37 _ _ _ fact1435 fact1437 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1655 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic86 _ _ _ fact452 fact1654 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1656 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic86 _ _ _ fact815 fact1455 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1657 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic86 _ _ _ fact1655 fact1656 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1658 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic9 _ _ _ fact453 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1659 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic9 _ _ _ fact1658 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1660 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic1 _ _ _ fact1400 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1661 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic1 _ _ _ fact1660 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1662 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic86 _ _ _ fact455 fact1465 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1663 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic86 _ _ _ fact832 fact1398 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1664 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic86 _ _ _ fact1662 fact1663 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1665 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic1 _ _ _ fact1399 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1666 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic1 _ _ _ fact1665 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1667 : TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic68 _ _ _ fact1617 fact10 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1668 : Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic68 _ _ _ fact1620 fact11 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1669 : ¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic27 _ _ _ fact1621 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1670 : ¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic27 _ _ _ fact1622 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1671 : T0Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic68 _ _ _ fact1625 fact22 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1672 : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic30 _ _ _ fact1155 fact1029 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1673 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic30 _ _ _ fact1160 fact1031 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1674 : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogic28 _ _ _ fact1033 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1675 : TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic30 _ _ _ fact1168 fact1035 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1676 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogic28 _ _ _ fact1045 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1677 : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic30 _ _ _ fact1179 fact1046 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1678 : ¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogic28 _ _ _ fact1048 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact1679 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1680 : CountablyCompactSpace Circle :=
  propLogic10 _ _ fact1679 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1681 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1682 : RegularSpace Circle :=
  propLogic10 _ _ fact1681 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1683 : BaireSpace Circle :=
  propLogic29 _ _ _ fact1680 fact1682 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact1684 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1685 : LocallyCompactSpace Circle :=
  propLogic57 _ _ _ fact1684 fact1679 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact1686 : T2Space Circle :=
  propLogic10 _ _ fact1681 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1687 : TopologyByExample.KCSpace Circle :=
  propLogic6 _ _ fact1686 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact1688 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic10 _ _ fact1687 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1689 : Nonempty Circle := by
  have h3233 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h3233
theorem fact1690 : BaireSpace (Circle × Circle) :=
  have _h3234 : Nonempty Circle := condition1689
  have _h3235 : Nonempty Circle := condition1689
  propLogic91 _ _ _ _ _ fact1683 fact1685 fact1688 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1691 : T2Space (Circle × Circle) :=
  propLogic89 _ _ fact1686 fact1686 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1692 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic6 _ _ fact1691 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1693 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic6 _ _ fact1692 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1694 : CompactSpace (Circle × Circle) :=
  propLogic89 _ _ fact1679 fact1679 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1695 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic6 _ _ fact1685 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact1696 : TopologyByExample.CoreCompactSpace (Circle × Circle) :=
  propLogic89 _ _ fact1695 fact1695 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1697 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1698 : ¬(DiscreteTopology Circle) :=
  propLogic0 _ _ fact1697 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1699 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1700 : ¬(Countable Circle) :=
  propLogic116 _ _ _ fact1698 fact1699 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact1701 : ¬(Countable (Circle × Circle)) :=
  have _h3254 : Nonempty Circle := condition1689
  have _h3255 : Nonempty Circle := condition1689
  propLogic112 _ _ fact1700 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1702 : T1Space Circle :=
  propLogic6 _ _ fact1686 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1703 : TopologyByExample.DSpace Circle :=
  propLogic6 _ _ fact1702 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact1704 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic89 _ _ fact1703 fact1703 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1705 : FirstCountableTopology Circle :=
  propLogic6 _ _ fact1681 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact1706 : FirstCountableTopology (Circle × Circle) :=
  propLogic89 _ _ fact1705 fact1705 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1707 : TopologyByExample.SoberSpace Circle :=
  propLogic6 _ _ fact1686 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact1708 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic89 _ _ fact1707 fact1707 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1709 : TopologyByExample.TDSpace Circle :=
  propLogic6 _ _ fact1702 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact1710 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic89 _ _ fact1709 fact1709 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1711 : TopologicalSpace.SeparableSpace Circle :=
  propLogic57 _ _ _ fact1684 fact1679 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1712 : T0Space Circle :=
  propLogic57 _ _ _ fact1711 fact1699 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1713 : T0Space (Circle × Circle) :=
  propLogic89 _ _ fact1712 fact1712 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1714 : T1Space (Circle × Circle) :=
  propLogic89 _ _ fact1702 fact1702 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1715 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic89 _ _ fact1688 fact1688 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (Circle)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
