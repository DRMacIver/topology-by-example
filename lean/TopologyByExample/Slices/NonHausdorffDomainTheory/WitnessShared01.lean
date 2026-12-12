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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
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
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.Submetrizable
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact2 : BaireSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact3 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact4 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact5 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact6 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact7 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact8 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact9 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact10 : T0Space TopologyByExample.ArensFort :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact11 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact12 : T1Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact13 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic48 _ _ _ _ fact0 fact12 fact5 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact14 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact15 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact16 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic17 _ _ fact15 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact17 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact18 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact19 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic7 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact20 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact21 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact20 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact22 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact23 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact19 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact24 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact25 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic20 _ _ fact24 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact26 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact27 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact26 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact28 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact29 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact30 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact31 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact30 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact32 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact28 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact33 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact34 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact33 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact35 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact14 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition36 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h50 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h50
theorem fact37 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact38 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact29 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact39 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact39 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact41 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact42 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact43 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic24 _ _ _ fact41 fact42 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact44 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact18 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact45 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact46 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact47 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact46 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact48 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact49 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact50 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact51 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic20 _ _ fact50 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact52 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h72 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact53 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic16 _ _ fact45 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact55 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h80 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact56 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact57 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition58 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h87 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition59 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h89 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h89
theorem fact60 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h88 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h90 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact57 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact61 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact60 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact62 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic29 _ _ fact61 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact63 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact64 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact65 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h99 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h100 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact64 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact66 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact65 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact67 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact66 («conditional_rule.closed-extension-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact68 : BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact69 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h109 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h110 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact63 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact70 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact69 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact71 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact70 («conditional_rule.closed-extension-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact72 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact73 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact74 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact75 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact76 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact77 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact72 fact76 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact78 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic35 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact79 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h125 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h125
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact80 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact81 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact82 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact80 fact81 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact83 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact79 fact82 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact84 : CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic35 _ _ fact83 («conditional_rule.closed-extension-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact85 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact86 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact87 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact88 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact89 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact90 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact91 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact92 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact93 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact94 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact95 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact90 fact94 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact96 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact87 fact95 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact97 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic35 _ _ fact96 («conditional_rule.closed-extension-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact98 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact99 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h160 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h160
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h160
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact100 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic86 _ _ _ _ fact98 fact85 fact99 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact101 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact102 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact103 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact101 fact102 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact104 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact100 fact103 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact105 : Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic35 _ _ fact104 («conditional_rule.closed-extension-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact106 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact107 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact106 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact108 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact107 («conditional_rule.closed-extension-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact109 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h174 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h174
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact110 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ _ fact98 fact109 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact111 : ¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact110 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact112 : ¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact111 («conditional_rule.closed-extension-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact113 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h181 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic17 _ _ fact56 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact114 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact113 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact115 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact114 («conditional_rule.closed-extension-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition116 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h188 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h189 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h188
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h189
  have h187 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h188
    let h_nonempty := h189
    exact (inferInstance))
  exact h187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition117 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := by
  have h190 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition116
  let : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := h190
  have h186 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h186
theorem fact118 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h191 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition117
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact119 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact89 fact93 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact120 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact86 fact119 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact121 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic35 _ _ fact120 («conditional_rule.closed-extension-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact123 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact122 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact124 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact123 («conditional_rule.closed-extension-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact125 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact126 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact125 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact127 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic37 _ _ _ fact126 («conditional_rule.closed-extension-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact128 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact129 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h212 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic17 _ _ fact128 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact130 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact129 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact131 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact130 («conditional_rule.closed-extension-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact132 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic61 _ _ _ fact98 fact106 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact133 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact134 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact133 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact135 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact134 («conditional_rule.closed-extension-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact136 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact137 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h227 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h228 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic62 _ _ _ fact136 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact138 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact137 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact139 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact138 («conditional_rule.closed-extension-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact140 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact141 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact142 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact143 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact141 fact142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact144 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact98 fact143 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact145 : T0Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic35 _ _ fact144 («conditional_rule.closed-extension-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact146 : ¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h241 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition117
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact147 : ¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h244 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition117
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact148 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact132 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact149 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic30 _ _ fact148 («conditional_rule.closed-extension-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact150 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h251 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition117
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact151 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact152 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact153 : ¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact152 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact154 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic29 _ _ fact153 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact155 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact156 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h265 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h264 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact155 h265
    exact h264
theorem fact157 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact158 : TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic87 _ _ _ _ _ _ _ _ _ _ fact156 fact157 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact159 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact160 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact159 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact161 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact162 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact163 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ fact160 fact162 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact164 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic17 _ _ fact163 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact165 : ¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic7 _ _ _ fact158 fact164 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact166 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact167 : ¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact166 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact168 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact167 («conditional_rule.closed-extension-b-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact169 : BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact170 : T1Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact171 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic20 _ _ fact170 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact172 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact173 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 _ _ _ fact172 fact152 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact174 : ¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact173 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact175 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact176 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition177 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h297 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h297
  have h298 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h297
    exact (inferInstance))
  let : Nonempty Bool := h298
  have h296 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h297
    let h_nonempty := h298
    exact (inferInstance))
  exact h296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition178 : Nonempty TopologyByExample.NatUpperSpace := by
  have h300 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h300
theorem fact179 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h299 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition177
  have _h301 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic81 _ _ _ _ _ fact176 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact180 : ¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact179 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact181 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact180 («conditional_rule.closed-extension-coherent» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact182 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h311 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h311
  have h312 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h311
    exact (inferInstance))
  let : Nonempty Bool := h312
  (by
    let I := Bool
    let h_nontrivial := h311
    let h_nonempty := h312
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact183 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact184 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact185 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h315 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition177
  have _h316 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact184 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact186 : ¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact185 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact187 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact186 («conditional_rule.closed-extension-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact188 : ¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact165 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact189 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact188 («conditional_rule.closed-extension-compact-open-basis» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact190 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact191 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact192 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ _ fact156 fact191 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact193 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ _ fact192 fact191 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact194 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact195 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic83 _ _ _ _ fact190 fact194 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact196 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact197 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact198 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact199 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact200 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact201 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact197 fact200 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact202 : TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact195 fact201 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact203 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact202 («conditional_rule.closed-extension-core-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact204 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact205 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact204 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact206 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact207 : ¬(Countable (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic16 _ _ fact206 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact208 : ¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact207 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact209 : ¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact208 («conditional_rule.closed-extension-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact210 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact211 : ¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h360 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition177
  have _h361 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic62 _ _ _ fact210 («conditional_rule.product-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact212 : ¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact211 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact213 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact212 («conditional_rule.closed-extension-d-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact214 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact215 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact216 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact217 : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic16 _ _ fact216 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
theorem fact218 : ¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact217 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact219 : ¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact218 («conditional_rule.closed-extension-finite» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact220 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact221 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact222 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ fact220 fact221 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact223 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic88 _ _ _ fact170 fact222 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact224 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact223 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact225 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact224 («conditional_rule.closed-extension-first-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition226 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h385 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition227 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) := by
  have h386 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition226
  let : Nonempty (OnePoint TopologyByExample.OpenLongRay) := h386
  have h384 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h384
theorem fact228 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  have _h387 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) := condition227
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact229 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact230 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic17 _ _ fact229 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
theorem fact231 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact230 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact232 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact231 («conditional_rule.closed-extension-noetherian» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic8 _ _ _ fact172 fact152 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact234 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact233 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact235 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic37 _ _ _ fact234 («conditional_rule.closed-extension-scott» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact236 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact237 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic17 _ _ fact236 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact238 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact237 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact239 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact238 («conditional_rule.closed-extension-second-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact240 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact241 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic61 _ _ _ fact240 fact210 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact242 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact243 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h418 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition177
  have _h419 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic62 _ _ _ fact242 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact244 : ¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact243 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact245 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact244 («conditional_rule.closed-extension-sober» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact246 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact247 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact248 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic43 _ _ _ fact240 fact198 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact249 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact247 fact248 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact250 : TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact172 fact249 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact251 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact250 («conditional_rule.closed-extension-t-d» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact252 : T0Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact253 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic20 _ _ fact252 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact254 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact255 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact254 fact240 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact256 : T0Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact253 fact255 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact257 : T0Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact256 («conditional_rule.closed-extension-t0» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact258 : ¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  have _h447 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) := condition227
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact259 : ¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  have _h450 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) := condition227
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact260 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h455 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition177
  have _h456 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic67 _ _ _ _ _ fact241 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact261 : ¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact260 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact261 («conditional_rule.closed-extension-well-filtered» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact263 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) :=
  have _h461 : Nonempty ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) := condition227
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))
theorem fact264 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h466 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h467 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact57 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact265 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact264 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact266 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic29 _ _ fact265 («conditional_rule.closed-extension-alexandrov-reflection» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact267 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h474 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h475 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact64 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact268 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact267 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact269 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact268 («conditional_rule.closed-extension-b-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact270 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact271 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h484 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h485 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact63 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact272 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact271 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact273 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact272 («conditional_rule.closed-extension-c-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact274 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition275 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h492 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h492
theorem fact276 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h493 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h494 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic78 _ _ _ _ _ fact274 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact277 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact276 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact278 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact277 («conditional_rule.closed-extension-coherent» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact279 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact280 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact279 fact81 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact281 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact282 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact283 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact80 fact282 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact284 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact280 fact283 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact285 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact284 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact286 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact287 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact288 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact289 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact288 fact94 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact290 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact90 fact200 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact291 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact289 fact290 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact292 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact291 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact293 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact294 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact293 fact102 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact295 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact296 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact101 fact295 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact297 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact294 fact296 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact298 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact299 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h531 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h532 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic62 _ _ _ fact210 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact300 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact299 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact301 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact300 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact302 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact303 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h539 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h540 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact302 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact304 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact303 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact305 : ¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact304 («conditional_rule.closed-extension-finite» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact306 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h547 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic17 _ _ fact56 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact307 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact306 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact308 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact307 («conditional_rule.closed-extension-first-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition309 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h554 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  let : Nonempty TopologyByExample.PosetTwoZeros := h554
  have h555 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  let : Nonempty TopologyByExample.NatTopScottSpace := h555
  have h553 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition310 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h556 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition309
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h556
  have h552 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h552
theorem fact311 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h557 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition310
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact312 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact287 fact93 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact313 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact89 fact199 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact314 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact312 fact313 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact315 : LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact314 («conditional_rule.closed-extension-locally-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact316 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact317 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h572 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h573 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic60 _ _ _ fact316 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact318 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact317 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact318 («conditional_rule.closed-extension-noetherian» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact320 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact321 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h580 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h581 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic39 _ _ _ _ _ fact320 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact322 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact321 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact323 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic37 _ _ _ fact322 («conditional_rule.closed-extension-scott» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact324 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h588 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic17 _ _ fact128 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact325 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact324 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact326 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact325 («conditional_rule.closed-extension-second-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact327 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact328 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact329 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h597 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h598 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact328 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact330 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact329 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact331 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact332 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h605 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h606 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic57 _ _ _ fact136 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact333 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic60 _ _ _ fact332 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact334 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact333 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact335 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact336 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact335 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact337 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact336 fact142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact338 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact141 fact240 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact339 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact337 fact338 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact340 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic35 _ _ fact339 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact341 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h621 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition310
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact342 : ¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h624 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition310
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact343 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h629 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition58
  have _h630 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic39 _ _ _ _ _ fact327 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact344 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact343 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact345 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ fact344 («conditional_rule.closed-extension-well-filtered» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact346 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h635 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition310
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact347 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact348 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h640 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h641 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h640
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h640
    let h_countable_bounded := h641
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact349 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact350 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact351 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact352 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact353 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact354 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ _ fact352 fact353 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact355 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact356 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact357 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact358 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic43 _ _ _ fact98 fact85 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact359 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact360 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact359 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact361 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact355 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact362 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact363 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact364 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact365 : AlexandrovDiscrete ℕ :=
  propLogic3 _ _ _ fact363 fact364 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact366 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact367 : BaireSpace ℕ :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact368 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact369 : T2Space ℕ :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact370 : TopologyByExample.KCSpace ℕ :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact371 : TopologyByExample.CoherentSpace ℕ :=
  propLogic4 _ _ fact370 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact372 : ¬(Finite ℕ) :=
  have h688 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h688
  (by
    let X := ℕ
    let h_infinite := h688
    exact (Infinite.not_finite))
theorem fact373 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact362 fact372 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact374 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact375 : LocallyCompactSpace ℕ :=
  propLogic43 _ _ _ fact363 fact374 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact376 : PrespectralSpace ℕ :=
  propLogic71 _ _ _ fact364 fact375 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact377 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic4 _ _ fact375 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact378 : Countable ℕ :=
  have h697 : Countable ℕ := inferInstance
  let : Countable ℕ := h697
  (by
    let X := ℕ
    let h_countable := h697
    exact (inferInstance))
theorem fact379 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact380 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact381 : T1Space ℕ :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact382 : TopologyByExample.DSpace ℕ :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact383 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact384 : FirstCountableTopology ℕ :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact385 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic5 _ _ fact373 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
theorem fact386 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact387 : TopologyByExample.SoberSpace ℕ :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact388 : T0Space ℕ :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact389 : TopologyByExample.TDSpace ℕ :=
  propLogic43 _ _ _ fact388 fact365 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact390 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic2 _ _ fact370 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
theorem fact391 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact392 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h724 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h724
  have h725 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h724
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h725
  have h726 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h724
    let h_nontrivial := h725
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h726
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h724
    let h_nontrivial := h725
    let h_nonempty := h726
    exact (inferInstance))
theorem fact393 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact394 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact395 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact396 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact397 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact398 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact399 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact400 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact401 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact402 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact403 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic44 _ _ _ fact400 fact402 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact404 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact405 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact406 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h750 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h750
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h750
    exact (not_countable))
theorem fact407 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact408 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic89 _ _ fact392 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact409 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact410 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact391 fact408 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact411 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact410 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact412 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact411 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact413 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact396 fact407 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact414 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact394 fact406 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact415 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact416 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact394 fact415 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact417 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic43 _ _ _ fact415 fact391 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact418 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic90 _ _ _ _ _ fact397 fact394 fact409 fact406 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact419 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact416 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact420 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact421 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact422 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact423 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact424 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact423 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact425 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact426 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact427 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact428 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact429 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact430 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact431 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact432 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact433 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact434 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact433 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact435 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact436 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact437 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact430 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact438 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact439 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact428 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact440 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact441 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact432 fact440 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact442 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact431 fact441 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact443 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact430 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact444 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact432 fact435 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact445 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic40 _ _ _ fact444 fact439 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact446 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact447 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact426 fact436 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact448 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact435 fact438 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact449 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact423 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact450 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ _ fact423 fact449 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact451 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact452 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic43 _ _ _ fact449 fact421 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact453 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact432 fact451 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact454 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic53 _ _ _ fact423 fact453 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact455 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic61 _ _ _ fact446 fact445 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact456 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact450 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact457 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact458 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact459 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact460 : ¬(TopologyByExample.CSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact461 : ¬(TopologyByExample.BSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MetricFan)))
theorem fact462 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact463 : BaireSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact462 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
theorem fact464 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact465 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact466 : TopologyByExample.KCSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact465 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MetricFan)))
theorem fact467 : TopologyByExample.CoherentSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact466 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MetricFan)))
theorem fact468 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact469 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact470 : ¬(PrespectralSpace TopologyByExample.MetricFan) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact471 : TopologyByExample.SoberSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact465 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MetricFan)))
theorem fact472 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan) :=
  propLogic44 _ _ _ fact471 fact457 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact473 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact474 : T1Space TopologyByExample.MetricFan :=
  propLogic4 _ _ fact465 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact475 : TopologyByExample.DSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MetricFan)))
theorem fact476 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact469 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact477 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact469 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MetricFan)))
theorem fact478 : TopologyByExample.TDSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MetricFan)))
theorem fact479 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan) :=
  propLogic8 _ _ _ fact478 fact458 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact480 : T0Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact462 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact481 : TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact466 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MetricFan)))
theorem fact482 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact483 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact482 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact484 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact485 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact484 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact486 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact487 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact488 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic14 _ _ _ fact485 fact487 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact489 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact488 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact490 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ _ fact486 fact489 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact491 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact492 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact493 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact494 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact495 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic5 _ _ fact494 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact496 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic8 _ _ _ fact491 fact495 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact497 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic14 _ _ _ fact485 fact487 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact498 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic5 _ _ fact482 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact499 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact500 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact501 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic5 _ _ fact499 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact502 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic5 _ _ fact501 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact503 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic5 _ _ fact502 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact504 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic42 _ _ _ fact500 fact503 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact505 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic83 _ _ _ _ fact370 fact377 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact506 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic84 _ _ _ fact505 fact377 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact507 : Countable (OnePoint ℕ) :=
  propLogic20 _ _ fact378 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact508 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic84 _ _ _ fact507 fact378 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact509 : T0Space (OnePoint ℕ) :=
  propLogic20 _ _ fact388 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact510 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic84 _ _ _ fact509 fact388 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact511 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact512 : BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact511 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℝ)))
theorem fact513 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact514 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact513 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact515 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact514 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℝ)))
theorem fact516 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact513 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact517 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact516 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact518 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact519 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact518 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact520 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact519 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact521 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact522 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact523 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact522 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℝ)))
theorem fact524 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h938 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h939 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h938
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h939
  (by
    let X := ℝ
    let h_continuum := h938
    let h_uncountable := h939
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact525 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic30 _ _ fact524 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition526 : Nonempty (CofiniteTopology ℝ) := by
  have h943 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h944 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h943
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h944
  have h945 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h943
    let h_uncountable := h944
    exact (inferInstance))
  let : Infinite ℝ := h945
  have h942 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h943
    let h_uncountable := h944
    let h_infinite := h945
    exact (inferInstance))
  exact h942
theorem fact527 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h946 : Nonempty (CofiniteTopology ℝ) := condition526
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℝ)))
theorem fact528 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact518 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact529 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact530 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact531 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic30 _ _ fact530 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℝ)))
theorem fact532 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact533 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact532 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℝ)))
theorem fact534 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact535 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic35 _ _ fact534 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact536 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h963 : Nonempty (CofiniteTopology ℝ) := condition526
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact537 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h966 : Nonempty (CofiniteTopology ℝ) := condition526
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact538 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic30 _ _ fact529 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact539 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h971 : Nonempty (CofiniteTopology ℝ) := condition526
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact540 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic13 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact541 : Countable ℚ := inferInstance
theorem fact542 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact543 : FirstCountableTopology ℚ :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact544 : SecondCountableTopology ℚ :=
  propLogic14 _ _ _ fact541 fact543 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact545 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic4 _ _ fact544 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact546 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact547 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic15 _ _ _ _ fact540 fact545 fact546 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact548 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact547 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact549 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact550 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic5 _ _ fact549 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact551 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact552 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact553 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact552 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact554 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
theorem fact555 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact554 («conditional_rule.open-extension-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact556 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact551 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact557 : T2Space ℚ :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact558 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic19 _ _ fact557 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact559 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact558 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact560 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact561 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact550 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact562 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact561 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact563 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact549 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact564 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact546 («conditional_rule.open-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact565 : RegularSpace ℚ :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact566 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic21 _ _ _ fact557 fact565 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact567 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic2 _ _ fact566 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact568 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic3 _ _ _ fact540 fact567 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact569 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact568 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact570 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact571 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic5 _ _ fact570 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact572 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact571 («conditional_rule.open-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact573 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic4 _ _ fact545 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact574 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact573 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition575 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := by
  have h1032 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
  exact h1032
theorem fact576 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1033 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition575
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact577 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact550 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic5 _ _ fact570 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact579 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact578 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact580 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic22 _ _ fact542 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact581 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact580 («conditional_rule.open-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact582 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact545 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact583 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact566 («conditional_rule.open-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact584 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic23 _ _ _ fact580 fact547 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact585 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact584 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact586 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact540 («conditional_rule.open-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact587 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1056 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition575
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact588 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1059 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition575
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact589 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1062 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition575
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact590 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact567 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact591 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h1067 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition575
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition592 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1075 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1075
  have h1076 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1075
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1076
  have h1074 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1075
    let h_infinite := h1076
    exact (inferInstance))
  exact h1074
theorem fact593 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1073 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1077 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic81 _ _ _ _ _ fact274 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact594 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic32 _ _ _ fact593 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact595 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic57 _ _ _ fact594 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact596 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic30 _ _ fact595 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact597 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact598 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact599 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic60 _ _ _ fact598 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact600 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic30 _ _ fact599 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact601 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact602 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact603 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact604 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact603 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact605 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact606 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact607 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact606 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact608 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact607 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact609 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact605 fact608 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact610 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact604 fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact611 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic56 _ _ _ fact602 fact610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact612 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic35 _ _ fact611 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact613 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact614 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact615 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact616 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact615 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact617 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact606 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact618 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact606 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact619 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact617 fact618 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact620 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact619 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact621 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact620 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact622 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact616 fact621 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact623 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact624 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact607 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact625 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact626 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact625 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact627 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact623 fact626 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact628 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact622 fact627 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact629 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact614 fact628 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact630 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic56 _ _ _ fact613 fact629 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact631 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic35 _ _ fact630 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact632 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact606 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact633 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1147 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1147
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1147
    exact (not_countable))
theorem fact634 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact632 fact633 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact635 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1149 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  propLogic17 _ _ fact634 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact636 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic32 _ _ _ fact635 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact637 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic57 _ _ _ fact636 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact638 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic30 _ _ fact637 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact639 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact640 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic61 _ _ _ fact639 fact598 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact641 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact642 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic60 _ _ _ fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact643 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic30 _ _ fact642 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact644 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact645 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact632 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact646 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact336 fact645 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact647 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact644 fact646 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact648 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic56 _ _ _ fact639 fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact649 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic35 _ _ fact648 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact650 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic60 _ _ _ fact640 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic30 _ _ fact650 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact652 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact653 : T2Space ℝ :=
  propLogic2 _ _ fact652 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact654 : T1Space ℝ :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact655 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact656 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact655 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact657 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition658 : Nonempty ℝ := by
  have h1186 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1186
theorem fact659 : ¬(Subsingleton ℝ) :=
  have _h1187 : Nonempty ℝ := condition658
  propLogic5 _ _ fact657 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact660 : ¬(DiscreteTopology ℝ) :=
  propLogic26 _ _ _ fact656 fact659 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact661 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic1 _ _ _ fact654 fact660 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact662 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h1191 : Nonempty ℝ := condition658
  have _h1192 : Nonempty ℝ := condition658
  propLogic27 _ _ fact661 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact663 : TopologyByExample.KCSpace ℝ :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact664 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact665 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact664 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact666 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic25 _ _ _ fact656 fact665 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact667 : ¬(PrespectralSpace ℝ) :=
  propLogic7 _ _ _ fact663 fact666 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact668 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic0 _ _ fact667 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact669 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h1205 : Nonempty ℝ := condition658
  have _h1206 : Nonempty ℝ := condition658
  propLogic27 _ _ fact668 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact670 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact671 : BaireSpace ℝ :=
  propLogic4 _ _ fact670 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact672 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact673 : LocallyCompactSpace ℝ :=
  propLogic14 _ _ _ fact656 fact672 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact674 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic2 _ _ fact663 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact675 : BaireSpace (ℝ × ℝ) :=
  have _h1215 : Nonempty ℝ := condition658
  have _h1216 : Nonempty ℝ := condition658
  propLogic91 _ _ _ _ _ fact671 fact673 fact674 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact676 : TopologyByExample.TDSpace ℝ :=
  propLogic4 _ _ fact654 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact677 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic8 _ _ _ fact676 fact661 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact678 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h1223 : Nonempty ℝ := condition658
  have _h1224 : Nonempty ℝ := condition658
  propLogic27 _ _ fact677 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact679 : T2Space (ℝ × ℝ) :=
  propLogic33 _ _ fact653 fact653 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact680 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact679 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact681 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact680 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact682 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h1233 : Nonempty ℝ := condition658
  have _h1234 : Nonempty ℝ := condition658
  propLogic27 _ _ fact664 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact683 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h1237 : Nonempty ℝ := condition658
  have _h1238 : Nonempty ℝ := condition658
  propLogic27 _ _ fact667 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact684 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic4 _ _ fact673 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact685 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic33 _ _ fact684 fact684 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact686 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact687 : ¬(Countable ℝ) :=
  propLogic26 _ _ _ fact686 fact659 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact688 : ¬(Countable (ℝ × ℝ)) :=
  have _h1247 : Nonempty ℝ := condition658
  have _h1248 : Nonempty ℝ := condition658
  propLogic27 _ _ fact687 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact689 : TopologyByExample.DSpace ℝ :=
  propLogic4 _ _ fact654 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact690 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic33 _ _ fact689 fact689 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact691 : ¬(Finite ℝ) :=
  propLogic5 _ _ fact664 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact692 : ¬(Finite (ℝ × ℝ)) :=
  have _h1257 : Nonempty ℝ := condition658
  have _h1258 : Nonempty ℝ := condition658
  propLogic27 _ _ fact691 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact693 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact672 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact694 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact693 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact695 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic33 _ _ fact694 fact694 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact696 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic33 _ _ fact673 fact673 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact697 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic5 _ _ fact664 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h1271 : Nonempty ℝ := condition658
  have _h1272 : Nonempty ℝ := condition658
  propLogic27 _ _ fact697 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact699 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic8 _ _ _ fact676 fact661 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact700 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h1277 : Nonempty ℝ := condition658
  have _h1278 : Nonempty ℝ := condition658
  propLogic36 _ _ _ fact699 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact701 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic33 _ _ fact693 fact693 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact702 : TopologyByExample.SoberSpace ℝ :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact703 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic33 _ _ fact702 fact702 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact704 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic33 _ _ fact676 fact676 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact705 : T0Space ℝ :=
  propLogic4 _ _ fact654 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact706 : T0Space (ℝ × ℝ) :=
  propLogic33 _ _ fact705 fact705 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact707 : T1Space (ℝ × ℝ) :=
  propLogic33 _ _ fact654 fact654 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact708 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic33 _ _ fact674 fact674 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℝ)) (Y := (ℝ)))
theorem fact709 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1297 : Nonempty ℝ := condition658
  have _h1298 : Nonempty ℝ := condition658
  propLogic27 _ _ fact666 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact710 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact711 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact712 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact713 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic15 _ _ _ _ fact710 fact711 fact712 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact714 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact715 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact714 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact716 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact715 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact717 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact718 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic14 _ _ _ fact715 fact717 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact719 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact720 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ _ fact716 fact719 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact721 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact722 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact723 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact714 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact724 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact716 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact725 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic5 _ _ fact712 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact726 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact711 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact727 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact728 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic5 _ _ fact727 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact729 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic5 _ _ fact728 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact730 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic0 _ _ fact729 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact731 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact732 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic14 _ _ _ fact715 fact717 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact733 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic5 _ _ fact728 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact734 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic5 _ _ fact733 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact735 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic42 _ _ _ fact710 fact734 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact736 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact737 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact738 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact739 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ _ fact736 fact738 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition740 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1339 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1339
theorem fact741 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1340 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition740
  have _h1341 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact739 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact742 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact743 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact742 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact744 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1346 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition740
  have _h1347 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact743 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact745 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact746 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact745 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact747 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact748 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact749 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ _ fact746 fact748 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact750 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact751 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic14 _ _ _ fact92 fact750 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact752 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact751 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact753 : BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1360 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition740
  have _h1361 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic63 _ _ _ _ _ _ _ fact749 fact93 fact752 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact754 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1364 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition740
  have _h1365 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact742 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact755 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact756 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition740
  have _h1369 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic81 _ _ _ _ _ fact755 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact757 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact758 : CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact757 fact81 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact759 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact760 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact745 fact759 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact761 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact762 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact761 fact94 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact763 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact736 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact764 : TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact763 fact750 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact765 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact766 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact765 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact767 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic9 _ _ _ fact102 fact92 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact768 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact767 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact769 : FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact766 fact768 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact770 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact746 fact93 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact771 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact772 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1396 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition740
  have _h1397 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic39 _ _ _ _ _ fact771 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact773 : TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact747 fact751 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact774 : ¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1402 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition740
  have _h1403 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic62 _ _ _ fact136 («conditional_rule.product-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact775 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact736 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact776 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact775 fact142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact777 : TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact748 fact752 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact778 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact779 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact778 fact198 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact780 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact778 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact781 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact782 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact780 fact781 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact783 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition784 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1422 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1423 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1422
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1423
  have h1421 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1422
    let h_nonempty := h1423
    exact (inferInstance))
  exact h1421
theorem fact785 : ¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1424 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1425 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic68 _ _ _ _ _ _ _ fact783 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact786 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact780 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact787 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact788 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact786 fact787 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact789 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact790 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact789 fact281 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact791 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact790 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
theorem fact792 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1439 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1439
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact793 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact792 fact282 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact794 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact789 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact795 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact796 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact794 fact795 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact797 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact778 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact798 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact799 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact798 fact200 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact800 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1456 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1456
  have h1457 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1456
    let h_countable_bounded := h1457
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact801 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact800 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact802 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1459 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1460 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact801 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact803 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact804 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1463 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1464 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact803 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact805 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact806 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact807 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1469 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1470 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact806 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact808 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact778 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact809 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact810 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact808 fact809 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact811 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic61 _ _ _ fact811 fact803 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact813 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact814 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1484 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1485 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic64 _ _ _ fact813 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact815 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact797 fact199 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact816 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1490 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1491 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic39 _ _ _ _ _ fact805 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact817 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact800 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact818 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1496 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic17 _ _ fact817 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact819 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact820 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1501 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1502 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact819 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact821 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic43 _ _ _ fact811 fact778 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact822 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact821 fact248 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact823 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact811 fact240 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact824 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact803 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact825 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1513 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1514 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact824 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact826 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact824 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact827 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1519 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1520 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact826 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact828 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1523 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1524 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic39 _ _ _ _ _ fact812 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact829 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact830 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact831 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact830 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact832 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact833 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic44 _ _ _ fact831 fact832 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact834 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact833 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact835 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1538 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition784
  have _h1539 : Nonempty TopologyByExample.NatUpperSpace := condition178
  propLogic38 _ _ _ fact834 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact836 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1545 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1545
  (by
    let X := ℕ
    let h_infinite := h1545
    exact (inferInstance))
theorem fact837 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1547 : Countable ℕ := inferInstance
  let : Countable ℕ := h1547
  have h1548 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1548
  (by
    let X := ℕ
    let h_countable := h1547
    let h_infinite := h1548
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact838 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic53 _ _ _ fact836 fact837 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact839 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact838 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition840 : Nonempty (CofiniteTopology ℕ) := by
  have h1552 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1552
  have h1551 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1552
    exact (inferInstance))
  exact h1551
theorem fact841 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1553 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1554 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact839 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact842 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact843 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact844 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact845 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact844 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact846 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic40 _ _ _ fact843 fact845 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact847 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact846 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact848 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1566 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1567 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact847 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact849 : Countable (CofiniteTopology ℕ) :=
  have h1573 : Countable ℕ := inferInstance
  let : Countable ℕ := h1573
  (by
    let X := ℕ
    let h_countable := h1573
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact850 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1575 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1575
  (by
    let X := ℕ
    let h_infinite := h1575
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact851 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ _ fact849 fact842 fact850 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact852 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1577 : Nonempty (CofiniteTopology ℕ) := condition840
  propLogic0 _ _ fact851 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact853 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1579 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1580 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic65 _ _ _ _ _ _ _ fact852 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact854 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1583 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1584 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact846 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact855 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact856 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact855 fact74 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact857 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact858 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact859 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact858 fact81 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact860 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact855 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact861 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact860 fact759 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact862 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact860 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact863 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact862 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact864 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact863 fact94 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact865 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact849 fact102 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact866 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact843 fact750 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact867 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact868 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact867 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact869 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact868 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact870 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1612 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1613 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact869 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact871 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1618 : Countable ℕ := inferInstance
  let : Countable ℕ := h1618
  (by
    let X := ℕ
    let h_countable := h1618
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact872 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact871 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact873 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact872 fact768 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact874 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact844 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact875 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1624 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1625 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic64 _ _ _ fact874 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact876 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact862 fact93 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact877 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact878 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact877 fact839 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact879 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1634 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1635 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic39 _ _ _ _ _ fact878 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact880 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact871 fact767 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact881 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1640 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1641 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact845 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact882 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1644 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1645 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic62 _ _ _ fact136 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact883 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact884 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact883 fact142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact885 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact886 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1654 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1655 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic62 _ _ _ fact885 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact887 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1659 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1659
  (by
    let X := ℕ
    let h_infinite := h1659
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact888 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1660 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1661 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact887 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact889 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1664 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1665 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic39 _ _ _ _ _ fact844 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact890 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact891 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1669 : Nonempty (CofiniteTopology ℕ) := condition840
  propLogic92 _ _ _ _ _ _ fact858 fact871 fact842 fact850 fact890 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact892 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1671 : Nonempty (CofiniteTopology ℕ) := condition840
  have _h1672 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic38 _ _ _ fact891 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact893 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition894 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1678 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1678
theorem fact895 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1677 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1679 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact893 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact896 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic40 _ _ _ fact522 fact530 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact897 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact898 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1686 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1687 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact897 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact899 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact900 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact899 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact901 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact900 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact902 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact903 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact902 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact904 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  have _h1696 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1697 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic63 _ _ _ _ _ _ _ fact511 fact901 fact903 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact905 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1700 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1701 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact896 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact906 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact513 fact899 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact907 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact906 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact908 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact909 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact899 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact910 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact908 fact909 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact911 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact516 fact900 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact912 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact901 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact913 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact519 fact912 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact914 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1721 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1722 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1721
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1722
  (by
    let X := ℝ
    let h_continuum := h1721
    let h_uncountable := h1722
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact915 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1724 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1725 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1724
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1725
  have h1726 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1724
    let h_uncountable := h1725
    exact (inferInstance))
  let : Infinite ℝ := h1726
  (by
    let X := ℝ
    let h_continuum := h1724
    let h_uncountable := h1725
    let h_infinite := h1726
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact916 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic41 _ _ _ _ fact521 fact914 fact915 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact917 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1728 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1729 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact916 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact918 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact919 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ _ fact918 fact903 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact920 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact522 fact919 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact921 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact524 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact922 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact921 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact923 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1740 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1741 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact922 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact924 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1744 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic17 _ _ fact524 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact925 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact926 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1749 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1750 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic64 _ _ _ fact925 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact927 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact518 fact901 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact928 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ _ fact532 fact893 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact929 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1757 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1758 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic39 _ _ _ _ _ fact928 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact930 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1761 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic17 _ _ fact921 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact931 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1764 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1765 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact530 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact932 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact933 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1768 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1769 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic62 _ _ _ fact932 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact934 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact534 fact918 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact935 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic5 _ _ fact932 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact936 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1776 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1777 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic62 _ _ _ fact935 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact937 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1781 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1782 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1781
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1782
  have h1783 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1781
    let h_uncountable := h1782
    exact (inferInstance))
  let : Infinite ℝ := h1783
  (by
    let X := ℝ
    let h_continuum := h1781
    let h_uncountable := h1782
    let h_infinite := h1783
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact938 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1784 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1785 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact937 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact939 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1788 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1789 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic39 _ _ _ _ _ fact529 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact940 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact937 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact941 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic42 _ _ _ fact534 fact940 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact942 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1796 : Nonempty (CofiniteTopology ℝ) := condition526
  have _h1797 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact941 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact943 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact944 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact945 : BaireSpace Bool :=
  propLogic4 _ _ fact944 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact946 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact395 fact945 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact947 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact948 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact949 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact950 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact949 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact951 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact952 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic14 _ _ _ fact950 fact951 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact953 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact952 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition954 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1818 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition955 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1819 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition954
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1819
  have h1817 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1817
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition956 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1821 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1821
theorem fact957 : BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1820 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition955
  have _h1822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition956
  propLogic72 _ _ _ _ _ _ _ fact946 fact948 fact953 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact958 : Finite Bool :=
  have h1830 : Finite Bool := inferInstance
  let : Finite Bool := h1830
  (by
    let X := Bool
    let h_finite := h1830
    exact (inferInstance))
theorem fact959 : AlexandrovDiscrete Bool :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact960 : TopologyByExample.BSpace Bool :=
  propLogic2 _ _ fact959 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact961 : TopologyByExample.CSpace Bool :=
  propLogic2 _ _ fact960 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact962 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact396 fact961 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact963 : TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic71 _ _ _ fact962 fact950 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact964 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact965 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1837 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition955
  have _h1838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition956
  propLogic73 _ _ _ _ _ fact964 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact966 : CompactSpace Bool :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact967 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact397 fact966 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact968 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact969 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic71 _ _ _ fact967 fact968 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact970 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
theorem fact971 : TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic71 _ _ _ fact970 fact951 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact972 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact973 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact974 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact973 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact975 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact409 fact974 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact976 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact947 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact977 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic71 _ _ _ fact975 fact976 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact978 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact963 fact971 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact979 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic59 _ _ _ fact414 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact980 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1863 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition956
  propLogic17 _ _ fact979 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact981 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact943 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact982 : T2Space Bool :=
  propLogic2 _ _ fact981 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact983 : TopologyByExample.SoberSpace Bool :=
  propLogic4 _ _ fact982 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact984 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact416 fact983 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact985 : TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic71 _ _ _ fact984 fact952 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact986 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact943 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact987 : T0Space Bool :=
  propLogic2 _ _ fact986 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact988 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact415 fact987 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact989 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact990 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic71 _ _ _ fact988 fact989 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact991 : TopologyByExample.KCSpace Bool :=
  propLogic4 _ _ fact982 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact992 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic2 _ _ fact991 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact993 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact419 fact992 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact994 : TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic71 _ _ _ fact993 fact953 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact995 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact615 fact620 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact996 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact997 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact607 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact998 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact606 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact999 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact997 fact998 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1000 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact1001 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1000 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact1002 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1906 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1907 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic63 _ _ _ _ _ _ _ fact996 fact999 fact1001 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1003 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1912 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1912
  have h1913 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1912
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1913
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1912
    let h_infinite := h1913
    exact (Infinite.not_finite))
theorem fact1004 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact606 fact1003 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1005 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1915 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1916 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic62 _ _ _ fact1004 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1006 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact615 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1007 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact620 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact1008 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1006 fact1007 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1009 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact999 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1010 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact288 fact1009 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1011 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1929 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1930 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic62 _ _ _ fact633 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1012 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1933 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1934 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic62 _ _ _ fact1003 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1013 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1014 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1939 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1940 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic64 _ _ _ fact1013 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1015 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact287 fact999 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1016 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact1004 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1947 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1948 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic62 _ _ _ fact1016 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1018 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1019 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact1020 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1018 fact1019 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1021 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1022 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1023 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1022 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1024 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic80 _ _ _ _ fact293 fact1021 fact1023 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1025 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1961 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1962 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic38 _ _ _ fact1024 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1026 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact1013 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1027 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1967 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1968 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic38 _ _ _ fact1026 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1028 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1018 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1029 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1028 fact1001 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1030 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1031 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1030 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1032 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic25 _ _ _ fact1031 fact1023 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1033 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1979 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1980 : Nonempty (WithDiscreteTopology ℝ) := condition592
  propLogic38 _ _ _ fact1032 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1034 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h1983 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1984 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic63 _ _ _ _ _ _ _ fact996 fact901 fact903 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1035 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1987 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h1988 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic81 _ _ _ _ _ fact274 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1036 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact1006 fact900 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1037 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact288 fact912 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1038 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact623 fact919 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1039 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact1040 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1997 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  propLogic17 _ _ fact1039 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1041 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2000 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h2001 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic64 _ _ _ fact1013 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1042 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact287 fact901 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1043 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact1018 fact902 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1044 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2008 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h2009 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic62 _ _ _ fact932 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1045 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact336 fact918 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1046 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2014 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h2015 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact1024 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1047 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2018 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h2019 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact1026 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1048 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact1028 fact903 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1049 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2024 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h2025 : Nonempty TopologyByExample.SpecRealSpace := condition894
  propLogic38 _ _ _ fact1032 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1050 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic44 _ _ _ fact142 fact136 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1051 : Nonempty TopologyByExample.Telophase := by
  have h2030 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2030
theorem fact1052 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2031 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2032 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic57 _ _ _ fact1050 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1053 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact1054 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact1053 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1055 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2037 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2038 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic60 _ _ _ fact1054 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1056 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1057 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h2041 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2042 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic72 _ _ _ _ _ _ _ fact1056 fact93 fact752 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1058 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact1059 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact1058 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact1060 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact1054 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact1061 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic8 _ _ _ fact1059 fact1060 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1062 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2051 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2052 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic60 _ _ _ fact1061 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1063 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact1064 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2055 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2056 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic78 _ _ _ _ _ fact1063 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1065 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact1066 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1065 fact81 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1067 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2061 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2062 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic60 _ _ _ fact1053 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1068 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact1069 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact1068 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact1070 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1069 fact94 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1071 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact1072 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact1071 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact1073 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact1074 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic53 _ _ _ fact1072 fact1073 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact1075 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2073 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2074 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic60 _ _ _ fact1074 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1076 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact1058 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact1077 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1076 fact750 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1078 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1079 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2081 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2082 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic57 _ _ _ fact1078 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1080 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact1081 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic4 _ _ fact1080 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact1082 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1081 fact768 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1083 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic8 _ _ _ fact74 fact1078 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1084 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2091 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2092 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic74 _ _ _ fact1083 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1085 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1068 fact93 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1086 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic5 _ _ fact1063 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2099 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2100 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic60 _ _ _ fact1086 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1088 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic8 _ _ _ fact1059 fact1060 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2105 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2106 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic75 _ _ _ _ _ fact1088 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1090 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1080 fact767 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1091 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact1092 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1091 fact751 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1093 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2113 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2114 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic57 _ _ _ fact136 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1094 : T0Space TopologyByExample.Telophase :=
  propLogic4 _ _ fact1058 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact1095 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1094 fact142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1096 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2121 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2122 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic57 _ _ _ fact885 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1097 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic5 _ _ fact885 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1098 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2127 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2128 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic57 _ _ _ fact1097 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1099 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact1091 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1100 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic71 _ _ _ fact1099 fact752 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1101 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic5 _ _ fact1097 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1102 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic42 _ _ _ fact142 fact1101 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1103 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2139 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2140 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  propLogic57 _ _ _ fact1102 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1104 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1105 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1104 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1106 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1105 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1107 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1108 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact1109 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2147 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2147
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1110 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact1107 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1111 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1110 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1112 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1113 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic85 _ _ _ _ fact1112 fact1107 fact1105 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1114 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h2156 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h2156
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact1115 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1116 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1117 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ _ fact1116 fact1114 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1118 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2163 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2163
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1119 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1118 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1120 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1121 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact1120 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1122 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact1104 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1123 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic93 _ _ _ _ fact1112 fact1110 fact1104 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1124 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1123 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1125 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ _ fact1107 fact1106 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1126 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ _ fact1121 fact1115 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1127 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic53 _ _ _ fact1112 fact1126 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1128 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1129 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1130 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1131 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1130 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1132 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic55 _ _ _ fact1129 fact1131 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1133 : BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic56 _ _ _ fact1128 fact1132 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1134 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact948 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1135 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact434 fact1134 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1136 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact1135 fact290 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1137 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic34 _ _ _ fact94 fact1136 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1138 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic35 _ _ fact1137 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1139 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic35 _ _ fact1111 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1140 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1141 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic2 _ _ fact1140 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1142 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1141 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1143 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic55 _ _ _ fact1139 fact1142 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1144 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic56 _ _ _ fact1138 fact1143 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1145 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1146 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact435 fact1145 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1147 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact1146 fact296 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1148 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic34 _ _ _ fact102 fact1147 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1149 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic35 _ _ fact1148 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1150 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic35 _ _ fact1112 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1151 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1152 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic71 _ _ _ fact1151 fact1130 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1153 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic55 _ _ _ fact1150 fact1152 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1154 : Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic56 _ _ _ fact1149 fact1153 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1155 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic57 _ _ _ fact299 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1156 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic32 _ _ _ fact1155 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1157 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic30 _ _ fact1156 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1158 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic60 _ _ _ fact1157 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1159 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact136 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1160 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic30 _ _ fact1159 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1161 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic60 _ _ _ fact1160 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1162 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact449 fact989 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1163 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact1162 fact338 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1164 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic34 _ _ _ fact142 fact1163 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1165 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic35 _ _ fact1164 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1166 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic35 _ _ fact1116 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1167 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1168 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1167 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1169 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic55 _ _ _ fact1166 fact1168 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1170 : T0Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic56 _ _ _ fact1165 fact1169 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1171 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h2259 : Nonempty TopologyByExample.NatTopScottSpace := condition59
  let : Nonempty TopologyByExample.NatTopScottSpace := h2259
  have h2258 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h2258
theorem fact1172 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h2260 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition1171
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1173 : ¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic60 _ _ _ fact1172 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1174 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact606 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1175 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1176 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1177 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1175 fact1176 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1178 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact1004 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1179 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1180 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1179 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1181 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1180 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1182 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1009 fact1181 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1183 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact633 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1184 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1185 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1184 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1186 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact1003 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1187 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1188 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1189 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic8 _ _ _ fact1187 fact1188 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1190 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1189 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1191 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact999 fact1180 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1192 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact1016 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1193 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ _ fact621 fact626 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact1194 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1195 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1193 fact1194 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1196 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact634 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1197 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1198 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic61 _ _ _ fact1197 fact1184 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1199 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1198 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1200 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1199 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1201 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact645 fact1197 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1202 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1203 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1202 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1204 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic5 _ _ fact1202 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1205 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1204 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1206 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1198 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1207 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic5 _ _ fact1204 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1208 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic42 _ _ _ fact1197 fact1207 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1209 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1208 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1210 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact1211 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1212 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact1213 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1212 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1214 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic55 _ _ _ fact1211 fact1213 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1215 : TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact1210 fact1214 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1216 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact598 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1217 : ¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic57 _ _ _ fact1216 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1218 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic55 _ _ _ fact602 fact604 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1219 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact975 fact1218 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1220 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic2 _ _ fact958 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact1221 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic58 _ _ _ fact413 fact1220 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1222 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic55 _ _ _ fact613 fact614 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1223 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact1221 fact1222 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1224 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic60 _ _ _ fact979 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1225 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1226 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic57 _ _ _ fact1225 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1227 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic55 _ _ _ fact639 fact644 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1228 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact988 fact1227 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1229 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact640 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1230 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic57 _ _ _ fact1229 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1231 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic62 _ _ _ fact783 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1232 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic38 _ _ _ fact430 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1233 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ fact431 fact795 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1234 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ fact434 fact200 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1235 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic62 _ _ _ fact210 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1236 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic38 _ _ _ fact437 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1237 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ fact438 fact809 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1238 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic38 _ _ _ fact442 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1239 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ fact433 fact199 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1240 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic38 _ _ _ fact443 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1241 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1242 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ fact447 fact1241 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1243 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic14 _ _ _ fact295 fact809 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1244 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ fact448 fact1243 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1245 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic62 _ _ _ fact242 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1246 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic55 _ _ _ fact449 fact240 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1247 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic38 _ _ _ fact454 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1248 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic38 _ _ _ fact455 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic62 _ _ _ fact241 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1250 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic38 _ _ _ fact441 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1251 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic62 _ _ _ fact713 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1252 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact422 fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1253 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact426 fact715 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1254 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact427 fact721 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1255 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic38 _ _ _ fact430 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1256 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact431 fact723 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1257 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact434 fact724 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1258 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic62 _ _ _ fact712 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1259 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic38 _ _ _ fact437 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1260 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact438 fact726 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1261 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic38 _ _ _ fact442 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1262 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact433 fact716 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1263 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic38 _ _ _ fact443 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1264 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact448 fact711 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1265 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic62 _ _ _ fact727 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1266 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic55 _ _ _ fact449 fact710 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1267 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic38 _ _ _ fact454 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1268 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic38 _ _ _ fact455 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1269 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic38 _ _ _ fact441 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1270 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic60 _ _ _ fact1050 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1271 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact91 fact422 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1272 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact92 fact426 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1273 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1274 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact1273 fact427 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1275 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic57 _ _ _ fact430 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1276 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact759 fact431 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1277 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact94 fact434 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1278 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact102 fact435 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1279 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic57 _ _ _ fact437 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1280 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact768 fact438 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1281 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic57 _ _ _ fact442 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1282 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact93 fact433 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic57 _ _ _ fact443 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1284 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact767 fact448 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1285 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic60 _ _ _ fact136 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1286 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic56 _ _ _ fact142 fact449 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1287 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic57 _ _ _ fact454 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1288 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic57 _ _ _ fact455 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1289 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic57 _ _ _ fact441 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1290 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1291 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1290 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1292 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1293 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic14 _ _ _ fact1290 fact1292 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1294 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1293 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1295 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2480 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2480
theorem fact1296 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2479 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h2481 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1295
  propLogic63 _ _ _ _ _ _ _ fact996 fact1291 fact1294 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1297 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1176 fact1296 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1298 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2486 : Nonempty TopologyByExample.PosetTwoZeros := condition275
  have _h2487 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1295
  propLogic81 _ _ _ _ _ fact274 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1299 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic57 _ _ _ fact1298 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1300 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1187 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1301 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1302 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact279 fact1301 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1303 : CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1300 fact1302 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1304 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1184 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1305 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1179 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1306 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1307 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact1306 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1308 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact605 fact1307 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1309 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1305 fact1308 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1310 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact616 fact1290 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1311 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact623 fact1292 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1312 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic14 _ _ _ fact1310 fact1311 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1313 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1194 fact1312 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1314 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1315 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic14 _ _ _ fact1314 fact1305 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1316 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic14 _ _ _ fact293 fact605 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1317 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact1316 fact1306 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1318 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1315 fact1317 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1319 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1199 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1320 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1321 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact336 fact1320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1322 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1197 fact1321 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1324 : ¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact841 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1325 : ¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact848 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1326 : ¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact853 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1327 : ¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact854 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1328 : Nonempty ℚ := by
  have h2541 : Nonempty ℚ := inferInstance
  exact h2541
theorem fact1329 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2540 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2542 : Nonempty ℚ := condition1328
  propLogic81 _ _ _ _ _ fact1063 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1330 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact1329 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1331 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1332 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ fact1331 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1333 : ¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2549 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2550 : Nonempty ℚ := condition1328
  propLogic62 _ _ _ fact1332 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1334 : ¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact1333 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1335 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact1331 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1336 : ¬(PrespectralSpace ℚ) :=
  propLogic0 _ _ fact1335 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact1337 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2559 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2560 : Nonempty ℚ := condition1328
  propLogic62 _ _ _ fact1336 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1338 : ¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact1337 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1339 : TopologyByExample.SoberSpace ℚ :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact1340 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic44 _ _ _ fact1339 fact1335 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact1341 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2569 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2570 : Nonempty ℚ := condition1328
  propLogic62 _ _ _ fact1340 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1342 : ¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact1341 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1343 : ¬(Countable ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2575 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2576 : Nonempty ℚ := condition1328
  propLogic38 _ _ _ fact1074 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1344 : ¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact1343 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1345 : T1Space ℚ :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1346 : TopologyByExample.DSpace ℚ :=
  propLogic4 _ _ fact1345 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1347 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic3 _ _ _ fact1076 fact1346 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1348 : TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact1347 fact866 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1349 : ¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact870 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1350 : FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic3 _ _ _ fact1081 fact543 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1351 : FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact1350 fact873 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1352 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2595 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2596 : Nonempty ℚ := condition1328
  propLogic66 _ _ _ fact1335 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1353 : ¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact1352 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1354 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic5 _ _ fact1332 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2603 : Nonempty TopologyByExample.Telophase := condition1051
  have _h2604 : Nonempty ℚ := condition1328
  propLogic62 _ _ _ fact1354 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic60 _ _ _ fact1355 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1357 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact879 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1358 : SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic3 _ _ _ fact1080 fact544 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1359 : SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact1358 fact880 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1360 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact881 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1361 : ¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact882 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1362 : T0Space ℚ :=
  propLogic4 _ _ fact1345 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1363 : T0Space ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic3 _ _ _ fact1094 fact1362 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1364 : T0Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic56 _ _ _ fact1363 fact884 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1365 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact889 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1366 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1367 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1175 fact1366 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1368 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1367 fact1297 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1369 : ¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic57 _ _ _ fact1299 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1370 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic57 _ _ _ fact1304 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1371 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact608 fact604 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1372 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1371 fact1309 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1373 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1193 fact614 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1374 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1373 fact1313 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1375 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic60 _ _ _ fact634 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1376 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic60 _ _ _ fact1375 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1377 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic57 _ _ _ fact1319 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1378 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact645 fact644 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1379 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1378 fact1322 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1380 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic57 _ _ _ fact1323 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1381 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic55 _ _ _ fact506 fact1111 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1382 : TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic55 _ _ _ fact1381 fact90 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1383 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic55 _ _ _ fact508 fact1112 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1384 : Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic55 _ _ _ fact1383 fact101 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1385 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic62 _ _ _ fact1113 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1386 : ¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic38 _ _ _ fact1385 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1387 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic62 _ _ _ fact1125 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1388 : ¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic38 _ _ _ fact1387 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1389 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic55 _ _ _ fact510 fact1116 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1390 : T0Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic55 _ _ _ fact1389 fact141 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1391 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1392 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic44 _ _ _ fact644 fact1391 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1393 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact1392 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1394 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1395 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact1394 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1396 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact1395 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1397 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1366 fact1176 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1398 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact1394 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1399 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1187 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1400 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1213 fact1399 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1401 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1212 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1402 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1401 fact1300 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1403 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1212 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1404 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1187 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1405 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1403 fact1404 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1406 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact1403 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1407 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1406 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1408 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1407 fact1181 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1409 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1184 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1410 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1188 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1411 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact604 fact1305 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1412 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1189 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1413 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact1406 fact1180 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1414 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact614 fact1194 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1415 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact603 fact1315 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1416 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1199 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1417 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic60 _ _ _ fact1391 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1418 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic56 _ _ _ fact644 fact1197 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1419 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1202 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1420 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1204 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1421 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1422 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic57 _ _ _ fact1208 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1423 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
theorem fact1424 : BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1423 fact1296 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1425 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic34 _ _ _ fact1366 fact1424 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1426 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic57 _ _ _ fact1298 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1427 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic32 _ _ _ fact1426 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1428 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
theorem fact1429 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic4 _ _ fact1428 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1430 : CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1429 fact1302 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1431 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic34 _ _ _ fact1401 fact1430 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1432 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
theorem fact1433 : ¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1432 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1434 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic32 _ _ _ fact1433 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1435 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
theorem fact1436 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic2 _ _ fact1435 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1437 : FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1436 fact1308 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1438 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic34 _ _ _ fact604 fact1437 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1439 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
theorem fact1440 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1439 fact1312 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1441 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic34 _ _ _ fact614 fact1440 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1442 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
theorem fact1443 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
theorem fact1444 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic94 _ _ _ _ fact1442 fact1428 fact1443 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1445 : ¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1446 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic32 _ _ _ fact1445 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1447 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic61 _ _ _ fact1442 fact1432 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1448 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic0 _ _ fact1447 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1449 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1448 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1450 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic32 _ _ _ fact1449 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1451 : T0Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic56 _ _ _ fact1442 fact1321 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1452 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic34 _ _ _ fact644 fact1451 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1453 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1447 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1454 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic32 _ _ _ fact1453 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1455 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
theorem fact1456 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact1455 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
theorem fact1457 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1456 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
theorem fact1458 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
theorem fact1459 : T1Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact1458 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
theorem fact1460 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact1459 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
theorem fact1461 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic8 _ _ _ fact1460 fact1457 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1462 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1461 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
theorem fact1463 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1464 : Nonempty TopologyByExample.Tangora := by
  have h2796 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h2796
theorem fact1465 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h2797 : Nonempty TopologyByExample.Tangora := condition1464
  propLogic0 _ _ fact1463 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
theorem fact1466 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
theorem fact1467 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic89 _ _ fact1466 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1468 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
theorem fact1469 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
theorem fact1470 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact1469 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
theorem fact1471 : T25Space TopologyByExample.Tangora :=
  propLogic2 _ _ fact1470 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
theorem fact1472 : T2Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact1471 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
theorem fact1473 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact1472 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
theorem fact1474 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact1473 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
theorem fact1475 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
theorem fact1476 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1475 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
theorem fact1477 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1476 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
theorem fact1478 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
theorem fact1479 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1478 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
theorem fact1480 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1479 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1481 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact1480 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
theorem fact1482 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic7 _ _ _ fact1473 fact1481 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
theorem fact1483 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
theorem fact1484 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact1472 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
theorem fact1485 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic61 _ _ _ fact1472 fact1479 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1486 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1485 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1487 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic44 _ _ _ fact1484 fact1486 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1488 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic5 _ _ fact1467 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
theorem fact1489 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic89 _ _ fact1468 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1490 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact1459 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1491 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h2839 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h2838 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic26 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact1483 fact1455 h2839
  exact h2838
theorem fact1492 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic1 _ _ _ fact1459 fact1491 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
theorem fact1493 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
theorem fact1494 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact1489 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
theorem fact1495 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic5 _ _ fact1477 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
theorem fact1496 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic8 _ _ _ fact1460 fact1457 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1497 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic5 _ _ fact1494 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
theorem fact1498 : T0Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact1459 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
theorem fact1499 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic2 _ _ fact1473 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
theorem fact1500 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact1501 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic5 _ _ fact1063 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1502 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic23 _ _ _ fact1071 fact1500 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact1503 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic23 _ _ _ fact1068 fact1053 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
