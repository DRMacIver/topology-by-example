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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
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
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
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
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
theorem fact0 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact2 : BaireSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact3 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact4 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact5 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact6 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact7 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact8 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact9 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact10 : T0Space TopologyByExample.ArensFort :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact11 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact12 : T1Space TopologyByExample.ArensFort :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact13 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic4 _ _ _ _ fact0 fact12 fact5 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact14 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact15 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact16 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic5 _ _ fact15 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact17 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact18 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact19 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic6 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact20 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact21 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact20 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact22 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact23 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact19 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact24 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact25 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic9 _ _ fact24 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact26 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact27 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact26 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact28 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact29 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact30 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact31 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact30 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact32 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact28 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact33 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact34 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact33 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact35 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact14 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition36 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h50 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h50
theorem fact37 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h51 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact38 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact29 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact39 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact39 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact41 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact42 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact43 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic11 _ _ _ fact41 fact42 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact44 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact18 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact45 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact46 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact47 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact46 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact48 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact49 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact50 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact51 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic9 _ _ fact50 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact52 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h72 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact53 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h75 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact45 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact55 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h80 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition36
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact56 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact57 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact58 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic12 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact59 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic13 _ _ _ fact58 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact60 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic14 _ _ fact59 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact61 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact62 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition63 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h94 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition64 : Nonempty TopologyByExample.NatUpperSpace := by
  have h96 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h96
theorem fact65 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h95 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h97 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact62 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact66 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact65 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact67 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact66 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact68 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact67 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact69 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact70 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h108 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h109 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact61 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact71 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact70 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact72 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact73 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact72 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact74 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition75 : Nonempty TopologyByExample.KhalimskyLine := by
  have h118 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition76 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h120
theorem fact77 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h119 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h121 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic19 _ _ _ _ _ fact74 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact78 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact77 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact79 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact78 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact80 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact79 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact81 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact82 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact83 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact84 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h134 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h135 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact83 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact85 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact84 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact86 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact85 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact87 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact86 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact88 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact89 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact90 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact91 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact92 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact93 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact94 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact95 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact96 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact97 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact98 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact94 fact97 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact99 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact100 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact101 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact102 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact103 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact104 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact105 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact101 fact104 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact106 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact98 fact105 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact107 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact91 fact106 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact108 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic24 _ _ fact107 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact109 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact110 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact111 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact112 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact113 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact114 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact115 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact113 fact114 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact116 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact112 fact115 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact117 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact109 fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact118 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic24 _ _ fact117 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact119 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact120 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h186 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h187 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic25 _ _ _ fact119 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact121 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact120 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact122 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact121 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact123 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact122 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact124 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact125 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic13 _ _ _ fact124 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact126 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact125 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact127 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact128 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h200 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic5 _ _ fact127 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact129 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact128 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact130 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact131 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact130 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition132 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h207 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition133 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h208 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  let : Nonempty TopologyByExample.NatTopScottSpace := h208
  have h206 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h206
theorem fact134 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h209 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition133
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact135 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact93 fact96 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact136 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact100 fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact137 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact135 fact136 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact138 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact90 fact137 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact139 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic24 _ _ fact138 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact140 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact141 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h227 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact140 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact141 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact143 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact142 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact143 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact145 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact146 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h238 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic26 _ _ _ _ _ fact145 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact147 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact148 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact147 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact149 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic27 _ _ _ fact148 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact150 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact151 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h249 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic5 _ _ fact150 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact152 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact151 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact153 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact152 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact154 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact153 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact155 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact156 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact157 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h260 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h261 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact156 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact158 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact157 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact159 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact158 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact160 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact159 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact161 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic13 _ _ _ fact57 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact162 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact161 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact163 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact164 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact165 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact166 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact167 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact168 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact169 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact170 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact168 fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact171 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact166 fact170 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact172 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact56 fact171 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact173 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic24 _ _ fact172 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact174 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h285 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition133
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact175 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h288 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition133
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact176 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h294 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h295 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic26 _ _ _ _ _ fact155 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact177 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact176 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact178 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ _ fact177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact179 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic18 _ _ fact178 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact180 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h301 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition133
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact181 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact182 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact183 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h307 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h307
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact184 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact185 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact186 : TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact187 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h313 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h313
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact188 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact189 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact190 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact191 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact192 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h325 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h325
  have h326 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h325
    let h_countable_bounded := h326
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact193 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact194 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact195 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ _ fact191 fact194 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact196 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact197 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact198 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact199 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact200 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact201 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact202 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact203 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ _ fact203 fact199 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact205 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact206 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact207 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic29 _ _ _ fact203 fact181 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact208 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact209 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact210 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact211 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact212 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact213 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact214 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic30 _ _ _ fact211 fact213 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact215 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact216 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact217 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact218 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact219 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact220 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact221 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic31 _ _ _ fact220 fact211 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact222 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact223 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact224 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact225 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact226 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ _ _ fact219 fact222 fact225 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact227 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact228 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ _ fact226 fact227 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact229 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact230 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic31 _ _ _ fact215 fact211 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact231 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact232 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact233 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact234 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic35 _ _ _ fact221 fact224 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact235 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic36 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact236 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact237 : PreconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact238 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact239 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact238 fact216 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact240 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact241 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact242 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic31 _ _ _ fact215 fact211 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact243 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ _ fact242 fact213 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact244 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact245 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact246 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic37 _ _ _ fact220 fact211 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact247 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ _ fact246 fact213 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact249 : ¬(TotallyDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic38 _ _ _ fact237 fact213 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact250 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic36 _ _ _ fact211 fact249 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact251 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact252 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ _ fact251 fact214 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact253 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact254 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact255 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact256 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact254 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact257 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact258 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic39 _ _ _ fact255 fact257 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact259 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact260 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact261 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact262 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact261 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact263 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact264 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic39 _ _ _ fact50 fact263 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact265 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact266 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact267 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact268 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h452 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h452
  (by
    let I := Bool
    let h_nontrivial := h452
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
theorem fact269 : BaireSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.baireSpace))
theorem fact270 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact271 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact272 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic32 _ _ _ fact271 fact267 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact273 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact274 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h462 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h462
  have h463 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h462
    exact (inferInstance))
  let : Nonempty Bool := h463
  (by
    let I := Bool
    let h_nontrivial := h462
    let h_nonempty := h463
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact275 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact276 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact277 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact278 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact279 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact280 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact281 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact282 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic40 _ _ _ fact278 fact281 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact283 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact284 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact285 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact286 : ¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact287 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic32 _ _ _ fact271 fact267 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact288 : TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_soberSpace
theorem fact289 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact290 : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic35 _ _ _ fact277 fact268 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact291 : ¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic35 _ _ _ fact279 fact265 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact292 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact293 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact294 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact295 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact296 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact297 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact298 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact299 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact300 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact301 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic32 _ _ _ fact295 fact299 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact302 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact303 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic37 _ _ _ fact114 fact300 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact304 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic28 _ _ _ fact169 fact119 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact305 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact306 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic29 _ _ _ fact169 fact102 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact307 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact308 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact309 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact310 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic39 _ _ _ fact169 fact309 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact311 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact312 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h523 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h522 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact311 h523
    exact h522
theorem fact313 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact314 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact315 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact316 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact317 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact313 fact316 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact318 : TopologyByExample.TDSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOne)))
theorem fact319 : ¬(TopologyByExample.CSpace TopologyByExample.OmegaOne) :=
  propLogic32 _ _ _ fact318 fact317 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact320 : ¬(TopologyByExample.BSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOne)))
theorem fact321 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact322 : BaireSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact321 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OmegaOne)))
theorem fact323 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact324 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne)))
theorem fact325 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact326 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic37 _ _ _ fact321 fact313 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact327 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact328 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic41 _ _ _ _ fact312 fact326 fact327 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact329 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic21 _ _ _ fact312 fact327 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact330 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic21 _ _ _ fact329 fact327 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact331 : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogic42 _ _ _ fact328 fact330 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
theorem fact332 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact333 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact334 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact335 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact336 : TopologyByExample.DSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OmegaOne)))
theorem fact337 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact338 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact339 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact340 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) :=
  propLogic32 _ _ _ fact318 fact317 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact341 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact342 : TopologyByExample.SoberSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OmegaOne)))
theorem fact343 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact344 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact323 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.OmegaOne)))
theorem fact345 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact214 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact346 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact218 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact347 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact228 («conditional_rule.open-extension-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact348 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact217 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact349 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact231 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact350 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact351 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact232 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact352 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact236 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact353 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact239 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact354 : Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact220 («conditional_rule.open-extension-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact355 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact240 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact356 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact241 («conditional_rule.open-extension-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact357 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact244 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact358 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact359 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact360 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic43 _ _ _ _ fact354 fact358 fact359 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact361 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic2 _ _ fact360 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact362 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact363 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact216 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact364 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact245 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact365 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact247 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact366 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact248 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact367 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact250 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact368 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact252 («conditional_rule.open-extension-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact369 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact253 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact370 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic7 _ _ fact254 («conditional_rule.open-extension-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact371 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact251 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact372 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact255 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact373 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic43 _ _ _ _ fact350 fact354 fact367 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact374 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact238 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact375 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact376 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition377 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h640 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition378 : Nonempty (WithDiscreteTopology ℝ) := by
  have h643 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h643
  have h644 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h643
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h644
  have h642 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h643
    let h_infinite := h644
    exact (inferInstance))
  exact h642
theorem fact379 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h641 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h645 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic44 _ _ _ _ _ fact376 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact380 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact379 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact381 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic16 _ _ _ fact380 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact382 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic18 _ _ fact381 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact383 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact384 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact385 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic20 _ _ _ fact384 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact386 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic18 _ _ fact385 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact387 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact388 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact389 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact390 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact391 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact392 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact393 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact394 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact395 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact396 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact392 fact395 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact397 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact390 fact396 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact398 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact388 fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact399 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ fact398 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact400 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact401 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact402 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact403 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact404 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact405 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact406 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic21 _ _ _ fact404 fact405 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact407 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact408 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact409 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact403 fact408 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact410 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact411 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact394 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact412 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact411 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact413 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact412 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact414 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact410 fact413 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact415 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic37 _ _ _ fact409 fact414 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact416 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact401 fact415 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact417 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact400 fact416 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact418 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ fact417 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact419 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact420 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h715 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h715
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h715
    exact (not_countable))
theorem fact421 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ _ fact419 fact420 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact422 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h717 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  propLogic5 _ _ fact421 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact423 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact422 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact424 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic16 _ _ _ fact423 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact425 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic18 _ _ fact424 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact426 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact427 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic28 _ _ _ fact426 fact384 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact428 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact429 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic20 _ _ _ fact428 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact430 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic18 _ _ fact429 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact431 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact432 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact433 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact432 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact434 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact419 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact435 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact433 fact434 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact436 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact431 fact435 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact437 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact426 fact436 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact438 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ fact437 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact439 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic20 _ _ _ fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact440 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic18 _ _ fact439 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact441 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact442 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact443 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact444 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact445 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact391 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact446 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact447 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact448 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact449 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact450 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact451 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact452 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact453 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact454 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact455 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic37 _ _ _ fact403 fact410 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact456 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic37 _ _ _ fact447 fact392 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact457 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic37 _ _ _ fact403 fact410 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact458 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic29 _ _ _ fact433 fact391 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact459 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic43 _ _ _ _ fact447 fact453 fact454 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact460 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact450 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact461 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact462 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic38 _ _ _ fact451 fact454 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact463 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact464 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact465 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact466 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic45 _ _ _ _ fact463 fact464 fact465 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact467 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact468 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact469 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact468 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact470 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact471 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic37 _ _ _ fact468 fact470 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact472 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact471 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact473 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic21 _ _ _ fact469 fact472 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact474 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact475 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact476 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact477 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact478 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact479 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact480 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact481 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic2 _ _ fact480 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact482 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic2 _ _ fact481 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact483 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact482 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact484 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact485 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic37 _ _ _ fact468 fact470 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact486 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic2 _ _ fact481 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact487 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic2 _ _ fact486 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact488 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic39 _ _ _ fact463 fact487 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact489 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact490 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h815 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h816 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact489 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact491 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact492 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h819 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h820 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic46 _ _ _ _ _ _ _ fact491 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact493 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact494 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact493 fact295 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact495 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact496 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact493 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact497 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact496 fact297 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact498 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact499 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h831 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h832 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact498 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact500 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact501 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h837 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h838 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic47 _ _ _ fact500 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact502 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact503 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact502 fact306 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact504 : ¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h845 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h846 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic25 _ _ _ fact307 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact505 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact491 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact506 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic43 _ _ _ _ fact496 fact113 fact505 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact507 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h853 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h854 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact506 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact508 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact509 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic39 _ _ _ fact168 fact508 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact510 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h861 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h862 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact509 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact511 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact512 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact513 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact514 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic30 _ _ _ fact511 fact513 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition515 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h869 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h869
theorem fact516 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h870 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h871 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact514 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact517 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact518 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact519 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h876 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h877 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact518 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact520 : ¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h880 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h881 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic48 _ _ _ _ _ _ _ fact293 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact521 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h884 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h885 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact517 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact522 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact523 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h888 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h889 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic44 _ _ _ _ _ fact522 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact524 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact525 : CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact524 fact297 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact526 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact527 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact526 fact298 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact528 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact526 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact529 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact530 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact529 fact104 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact531 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact532 : ¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h902 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h903 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact531 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact533 : ¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h906 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h907 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic25 _ _ _ fact119 («conditional_rule.product-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact534 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact531 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact535 : ¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h912 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h913 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact534 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact536 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact537 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact538 : FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact537 fact300 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact539 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact540 : ¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h922 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h923 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic47 _ _ _ fact539 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact541 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact528 fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact542 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact543 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h928 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h929 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact542 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact544 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact545 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h932 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h933 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic26 _ _ _ _ _ fact544 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact546 : SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact536 fact303 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact547 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h938 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h939 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic25 _ _ _ fact305 («conditional_rule.product-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact548 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact549 : TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact548 fact306 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact550 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact551 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact550 fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact552 : ¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h951 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic25 _ _ _ fact307 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact553 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact539 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact554 : ¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h957 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact553 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact555 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h960 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h961 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic49 _ _ _ _ _ fact304 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact556 : ¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h964 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  have _h965 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact512 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact557 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact181 fact95 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact558 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact559 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact182 fact558 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact560 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact558 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact561 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact562 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic37 _ _ _ fact560 fact561 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact563 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact562 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition564 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h981 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h982 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h981
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h982
  have h980 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h981
    let h_nonempty := h982
    exact (inferInstance))
  exact h980
theorem fact565 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h983 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h984 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic50 _ _ _ _ _ _ _ fact183 fact96 fact563 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact566 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact184 fact560 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact567 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h989 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h990 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic19 _ _ _ _ _ fact74 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact568 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact569 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact187 fact568 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact570 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact558 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact571 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact188 fact570 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact572 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact197 fact97 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact573 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1001 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1002 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact198 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact574 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1005 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1006 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact199 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact575 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1009 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1010 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact201 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact576 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact577 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact202 fact576 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact578 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1017 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1018 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic47 _ _ _ fact205 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact579 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact196 fact96 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact580 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact581 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1025 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic25 _ _ _ fact580 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact582 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1029 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1030 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic26 _ _ _ _ _ fact200 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact583 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1033 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic5 _ _ fact193 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact584 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1036 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1037 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact206 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact585 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic29 _ _ _ fact165 fact95 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact586 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact207 fact585 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact587 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact203 fact165 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact588 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1046 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact208 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact589 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1050 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1051 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact209 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact590 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1054 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1055 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic26 _ _ _ _ _ fact204 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact591 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1058 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition564
  have _h1059 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact210 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact592 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1065 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1065
  (by
    let X := ℕ
    let h_infinite := h1065
    exact (inferInstance))
theorem fact593 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1067 : Countable ℕ := inferInstance
  let : Countable ℕ := h1067
  have h1068 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1068
  (by
    let X := ℕ
    let h_countable := h1067
    let h_infinite := h1068
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact594 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic40 _ _ _ fact592 fact593 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact595 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact594 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition596 : Nonempty (CofiniteTopology ℕ) := by
  have h1072 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1072
  have h1071 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1072
    exact (inferInstance))
  exact h1071
theorem fact597 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1073 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1074 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact595 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact598 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact599 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact600 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact601 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact600 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact602 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic36 _ _ _ fact599 fact601 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact603 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact604 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1086 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1087 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact603 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact605 : Countable (CofiniteTopology ℕ) :=
  have h1093 : Countable ℕ := inferInstance
  let : Countable ℕ := h1093
  (by
    let X := ℕ
    let h_countable := h1093
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact606 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1095 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1095
  (by
    let X := ℕ
    let h_infinite := h1095
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact607 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic51 _ _ _ _ fact605 fact598 fact606 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact608 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1097 : Nonempty (CofiniteTopology ℕ) := condition596
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact609 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1099 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1100 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic46 _ _ _ _ _ _ _ fact608 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact610 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1103 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1104 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact602 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact611 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact612 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact611 fact295 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact613 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact614 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact615 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact614 fact297 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact616 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact617 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact616 fact298 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact618 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact616 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact619 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact618 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact620 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact619 fact104 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact621 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact605 fact114 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact622 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1126 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1127 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic25 _ _ _ fact119 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact623 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1132 : Countable ℕ := inferInstance
  let : Countable ℕ := h1132
  (by
    let X := ℕ
    let h_countable := h1132
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact624 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact623 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact625 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact624 fact300 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact626 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact618 fact103 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact627 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact628 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic32 _ _ _ fact627 fact595 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact629 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1142 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1143 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic26 _ _ _ _ _ fact628 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact630 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact623 fact303 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact631 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1148 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1149 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic15 _ _ _ fact601 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact632 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact627 fact306 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact633 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact634 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact633 fact169 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact635 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1158 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1159 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic26 _ _ _ _ _ fact600 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition636 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1163 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1163
theorem fact637 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1162 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1164 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact595 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact638 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1167 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1168 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact603 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact639 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1171 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1172 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic46 _ _ _ _ _ _ _ fact608 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact640 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1175 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1176 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact602 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact641 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact642 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact611 fact641 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact643 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic0 _ _ fact642 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact644 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact645 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact614 fact644 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact646 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact647 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact616 fact646 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact648 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact646 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact649 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact648 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact650 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact619 fact649 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact651 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact652 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1197 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1198 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact651 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact653 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact654 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact655 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact654 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact656 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic21 _ _ _ fact653 fact655 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact657 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact599 fact656 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact658 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact659 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact658 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact660 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact659 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact661 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1211 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1212 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact660 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact662 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact663 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1215 : Nonempty (CofiniteTopology ℕ) := condition596
  propLogic5 _ _ fact662 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact664 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact600 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact665 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1220 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1221 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic47 _ _ _ fact664 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact666 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact618 fact648 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact667 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1226 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1227 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic26 _ _ _ _ _ fact628 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact668 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact662 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact669 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1232 : Nonempty (CofiniteTopology ℕ) := condition596
  propLogic5 _ _ fact668 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact670 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1235 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1236 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact601 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact671 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact672 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1239 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1240 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact671 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact673 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact633 fact653 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact674 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact671 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact675 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1247 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1248 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact674 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact676 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1252 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1252
  (by
    let X := ℕ
    let h_infinite := h1252
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact677 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1253 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1254 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact676 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact678 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1257 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1258 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic26 _ _ _ _ _ fact600 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact679 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact680 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1262 : Nonempty (CofiniteTopology ℕ) := condition596
  propLogic52 _ _ _ _ _ _ fact614 fact623 fact598 fact606 fact679 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact681 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1264 : Nonempty (CofiniteTopology ℕ) := condition596
  have _h1265 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact680 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact682 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact683 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1270 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h1271 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic50 _ _ _ _ _ _ _ fact682 fact96 fact563 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact684 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact685 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact684 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact686 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact685 fact560 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact687 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact684 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact688 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact687 fact570 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact689 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact690 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact689 fact561 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact691 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact692 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1288 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h1289 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact691 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact693 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact694 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact693 fact576 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact695 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact696 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact697 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact696 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact698 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact695 fact697 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact699 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic53 _ _ _ fact687 fact698 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact700 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1304 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h1305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic47 _ _ _ fact699 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact701 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic37 _ _ _ fact686 fact690 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact702 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic37 _ _ _ fact110 fact693 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact703 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic37 _ _ _ fact111 fact576 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact704 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact702 fact703 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact705 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic37 _ _ _ fact685 fact689 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact706 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact705 fact562 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact707 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic29 _ _ _ fact164 fact92 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact708 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact707 fact585 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact709 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact710 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact709 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact711 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact695 fact710 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact712 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic40 _ _ _ fact163 fact711 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact713 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1330 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h1331 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact712 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact714 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact715 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic37 _ _ _ fact695 fact110 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact716 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic36 _ _ _ fact715 fact696 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact717 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic28 _ _ _ fact714 fact716 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact718 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1340 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h1341 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact717 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact719 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ fact706 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact720 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1346 : Nonempty TopologyByExample.KhalimskyLine := condition75
  have _h1347 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition76
  propLogic15 _ _ _ fact698 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact721 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact662 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact722 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1352 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1353 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact721 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact723 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact724 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact723 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact725 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1358 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1359 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact724 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact726 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1362 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1363 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic46 _ _ _ _ _ _ _ fact293 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact727 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1366 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1367 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact723 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact728 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact295 fact641 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact729 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic0 _ _ fact728 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact730 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact297 fact644 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact731 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact298 fact646 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact732 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact104 fact649 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact733 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1380 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1381 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact651 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact734 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1384 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1385 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact119 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact735 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1388 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1389 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact299 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact736 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1392 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic5 _ _ fact662 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact737 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1395 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1396 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic47 _ _ _ fact301 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact738 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact103 fact648 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact739 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact740 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1401 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1402 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic49 _ _ _ _ _ fact739 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact741 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1405 : Nonempty TopologyByExample.NatUpperSpace := condition64
  propLogic5 _ _ fact668 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact742 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1408 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1409 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact305 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact743 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1412 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1413 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact671 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact744 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact169 fact653 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact745 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1418 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1419 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact307 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact746 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1422 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1423 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact308 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact747 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1426 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1427 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic26 _ _ _ _ _ fact304 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact748 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1430 : Nonempty TopologyByExample.NatUpperSpace := condition64
  have _h1431 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact310 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact749 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h1434 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1435 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic50 _ _ _ _ _ _ _ fact441 fact648 fact655 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact750 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1438 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1439 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic44 _ _ _ _ _ fact376 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact751 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact443 fact646 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact752 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact446 fact649 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact753 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact410 fact656 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact754 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1448 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  propLogic5 _ _ fact662 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact755 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1451 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1452 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic47 _ _ _ fact450 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact756 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact445 fact648 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact757 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact457 fact654 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact758 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1459 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1460 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic25 _ _ _ fact671 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact759 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact433 fact653 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact760 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1465 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1466 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact459 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact761 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1469 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1470 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact460 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact762 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact757 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
theorem fact763 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1475 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1476 : Nonempty TopologyByExample.SpecRealSpace := condition636
  propLogic15 _ _ _ fact462 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact764 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition765 : Nonempty TopologyByExample.RealScottSpace := by
  have h1479 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1479
theorem fact766 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1480 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1481 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic54 _ _ _ _ _ _ _ fact764 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact767 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1484 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1485 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic55 _ _ _ _ _ fact522 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact768 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact769 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact768 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact770 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact769 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact771 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic42 _ _ _ fact770 fact529 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact772 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1494 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1495 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic20 _ _ _ fact384 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact773 : FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic42 _ _ _ fact388 fact537 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact774 : ¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1500 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1501 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic56 _ _ _ fact539 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact775 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic42 _ _ _ fact769 fact528 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact776 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1506 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1507 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic20 _ _ _ fact428 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact777 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact778 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1510 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1511 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic20 _ _ _ fact777 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact779 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic42 _ _ _ fact426 fact550 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact780 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact781 : ¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1518 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1519 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic20 _ _ _ fact780 («conditional_rule.product-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact782 : ¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1522 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1523 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic16 _ _ _ fact553 («conditional_rule.product-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact783 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1526 : Nonempty TopologyByExample.RealScottSpace := condition765
  have _h1527 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition515
  propLogic57 _ _ _ _ _ fact427 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition784 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1530 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1530
theorem fact785 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1531 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1532 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic16 _ _ _ fact489 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact786 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1535 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1536 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic16 _ _ _ fact62 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact787 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1539 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1540 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic58 _ _ _ _ _ _ _ fact491 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact788 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1543 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1544 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic16 _ _ _ fact61 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact789 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact790 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1547 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1548 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic59 _ _ _ _ _ fact789 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact791 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact792 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact791 fact496 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact793 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact794 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact793 fact99 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact795 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact796 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact795 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact797 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact796 fact101 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact798 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact799 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact800 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic42 _ _ _ fact798 fact799 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact801 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact800 fact113 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact802 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact803 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact804 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact805 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact803 fact804 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact806 : ¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1571 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1572 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic16 _ _ _ fact498 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact807 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1575 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  propLogic5 _ _ fact127 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact808 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1578 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1579 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic56 _ _ _ fact500 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact809 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact795 fact100 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact810 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact789 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact811 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1586 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1587 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic20 _ _ _ fact810 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact812 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1590 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1591 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic60 _ _ _ _ _ fact145 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact813 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1594 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  propLogic5 _ _ fact150 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact814 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1597 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1598 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic16 _ _ _ fact156 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact815 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact816 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact815 fact502 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact817 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact818 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact817 fact168 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact819 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic42 _ _ _ fact802 fact167 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact820 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1611 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1612 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic16 _ _ _ fact506 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact821 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1615 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1616 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic60 _ _ _ _ _ fact155 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact822 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1619 : Nonempty TopologyByExample.TwoLimitSequence := condition784
  have _h1620 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  propLogic16 _ _ _ fact509 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact823 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1624 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h1625 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic15 _ _ _ fact489 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact824 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic16 _ _ _ fact823 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact825 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1630 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h1631 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic15 _ _ _ fact62 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact826 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic16 _ _ _ fact825 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact827 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1636 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h1637 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic15 _ _ _ fact61 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact828 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic16 _ _ _ fact827 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact829 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact830 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact831 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact493 fact830 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact832 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact833 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic22 _ _ _ fact829 fact832 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact834 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1648 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1648
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact835 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact830 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact836 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact496 fact835 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact837 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic22 _ _ _ fact834 fact836 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact838 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact839 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact840 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact839 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact841 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact101 fact91 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact842 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic22 _ _ _ fact840 fact841 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact843 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact844 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1667 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h1667
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h1667
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact845 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic61 _ _ _ _ fact843 fact838 fact844 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact846 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact113 fact109 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact847 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic22 _ _ _ fact845 fact846 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact848 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact849 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact848 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact850 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h1677 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h1677
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact851 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ fact843 fact850 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact852 : ¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact851 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact853 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1682 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic5 _ _ fact127 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact854 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic16 _ _ _ fact853 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact855 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact100 fact90 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact856 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic22 _ _ _ fact839 fact855 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact858 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact857 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact859 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact860 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact859 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact861 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1695 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic5 _ _ fact150 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact862 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic16 _ _ _ fact861 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact863 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ fact843 fact848 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact864 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact863 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact865 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact864 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact866 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1706 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition63
  have _h1707 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic25 _ _ _ fact57 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact867 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic16 _ _ _ fact866 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact868 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact168 fact56 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact869 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic22 _ _ _ fact843 fact868 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact870 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact863 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact871 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact872 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1720 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1719 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact871 h1720
    exact h1719
theorem fact873 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact874 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact875 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact874 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact876 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact877 : ¬(AlexandrovDiscrete TopologyByExample.LongRay) :=
  propLogic30 _ _ _ fact873 fact876 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact878 : ¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact877 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact879 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact880 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact881 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact880 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact882 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact874 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact883 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic38 _ _ _ fact881 fact882 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact884 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact879 fact883 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact885 : ¬(TopologyByExample.BSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact884 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LongRay)))
theorem fact886 : ¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact885 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact887 : ¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic25 _ _ _ fact764 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact888 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact873 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact889 : ¬(TopologyByExample.CSpace TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact888 fact877 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact890 : ¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact889 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact891 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact879 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact892 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact893 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic62 _ _ _ fact891 fact892 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact894 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact895 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact894 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact896 : ¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact884 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact897 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact898 : RegularSpace TopologyByExample.LongRay :=
  propLogic21 _ _ _ fact872 fact897 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact899 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic21 _ _ _ fact898 fact897 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact900 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact899 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact901 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic62 _ _ _ fact900 fact770 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact902 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact903 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact902 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact904 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact905 : ¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact904 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact906 : ¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic25 _ _ _ fact384 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact907 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact908 : ¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact907 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact909 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact910 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic62 _ _ _ fact909 fact388 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact911 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic62 _ _ _ fact899 fact769 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact912 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact913 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact912 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact914 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact888 fact877 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact915 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact914 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact916 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact917 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic15 _ _ _ fact916 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact918 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic25 _ _ _ fact428 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact919 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic25 _ _ _ fact777 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact920 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact873 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact921 : T0Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic62 _ _ _ fact920 fact426 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact922 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic25 _ _ _ fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact923 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact58 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact924 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact88 fact684 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact925 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact89 fact685 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact926 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact830 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact927 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact928 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact926 fact927 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact929 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic16 _ _ _ fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact930 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact931 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact930 fact687 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact932 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact91 fact94 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact933 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact109 fact110 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact934 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic16 _ _ _ fact691 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact935 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic63 _ _ _ fact109 fact89 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact936 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact935 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact937 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact936 fact693 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact938 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic16 _ _ _ fact699 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact939 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact90 fact93 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact940 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic16 _ _ _ fact140 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact941 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact935 fact702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact942 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic20 _ _ _ fact57 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact943 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic22 _ _ _ fact56 fact164 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact944 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic16 _ _ _ fact712 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact945 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic16 _ _ _ fact717 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact946 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic16 _ _ _ fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact947 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact948 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic12 _ _ _ fact431 fact947 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact949 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact948 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact950 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact951 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact950 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact952 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact951 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact953 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact293 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact954 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact950 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact955 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact956 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact957 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact296 fact956 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact958 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact959 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact297 fact958 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact960 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact961 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact298 fact960 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact962 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact960 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact963 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact962 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact964 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact104 fact963 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact965 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact119 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact966 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact300 fact390 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact967 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact301 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact968 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact103 fact962 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact969 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact302 fact401 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact970 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact303 fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact971 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact305 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact972 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact947 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact973 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact169 fact431 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact974 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact307 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact975 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact308 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact976 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact304 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact977 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact310 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact978 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact376 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact979 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact447 fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact980 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic16 _ _ _ fact119 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact981 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact455 fact302 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact982 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact433 fact169 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact983 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact490 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact984 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact65 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact985 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact70 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact986 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1924 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1925 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic59 _ _ _ _ _ fact376 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact987 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact986 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact988 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic42 _ _ _ fact442 fact835 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact989 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact988 fact497 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact990 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic42 _ _ _ fact446 fact91 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact991 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact990 fact105 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact992 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic42 _ _ _ fact447 fact109 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact993 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact992 fact115 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact994 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact120 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact995 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact499 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact996 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact128 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact997 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic42 _ _ _ fact445 fact90 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact998 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact997 fact136 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact999 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1952 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1953 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic20 _ _ _ fact452 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact999 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1002 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact151 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1003 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact157 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1004 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1964 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h1965 : Nonempty TopologyByExample.NatTopScottSpace := condition132
  propLogic16 _ _ _ fact57 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1005 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact1004 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1006 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic42 _ _ _ fact433 fact56 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1007 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic22 _ _ _ fact1006 fact170 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1008 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic16 _ _ _ fact176 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1009 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact376 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1010 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic17 _ _ _ fact1009 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1011 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic13 _ _ _ fact384 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1012 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact392 fact390 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1013 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact388 fact1012 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1014 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact455 fact401 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1015 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact400 fact1014 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1016 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact456 fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1017 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact387 fact1016 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1018 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic13 _ _ _ fact428 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1019 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact433 fact431 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1020 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact426 fact1019 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic13 _ _ _ fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1022 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1023 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic45 _ _ _ _ fact426 fact387 fact1022 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1024 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact1023 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1025 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1026 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1025 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1027 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact1026 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1028 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact764 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1029 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact950 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1030 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact892 fact956 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1031 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1032 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact1031 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1033 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact1025 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1034 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact770 fact963 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1035 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact384 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1036 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact388 fact390 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1037 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact769 fact962 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1038 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact400 fact401 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1039 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact387 fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1040 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact428 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1041 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact777 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1042 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact426 fact431 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic15 _ _ _ fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1044 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1045 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1044 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1046 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1047 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact1046 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1048 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1049 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic37 _ _ _ fact1046 fact1048 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1050 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact1049 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1051 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic21 _ _ _ fact1047 fact1050 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1052 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact1045 fact1051 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1053 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1054 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1055 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact1053 fact1054 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1056 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact1052 fact1055 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1057 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact411 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact1058 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1057 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact1059 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1060 : TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact1058 fact1059 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1061 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1062 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1061 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1063 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact956 fact1062 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1064 : TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact1060 fact1063 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1065 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1066 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1065 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1067 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic16 _ _ _ fact1066 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1068 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1069 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1068 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1070 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact395 fact1069 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1071 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1072 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1071 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1073 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact390 fact1072 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1074 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact1070 fact1073 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1075 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic37 _ _ _ fact408 fact413 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact1076 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic37 _ _ _ fact1046 fact1048 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1077 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact1075 fact1076 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1078 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1079 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact401 fact1078 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1080 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact1077 fact1079 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1081 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic20 _ _ _ fact421 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1082 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic20 _ _ _ fact1081 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1083 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1084 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic28 _ _ _ fact1083 fact1065 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1085 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1084 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1086 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1085 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1087 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic16 _ _ _ fact1086 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1088 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1089 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact434 fact1088 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1090 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact431 fact1083 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1091 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact1089 fact1090 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1084 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1093 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic16 _ _ _ fact1092 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1094 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact948 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1095 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact951 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1096 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact950 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1097 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1061 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1098 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact958 fact1097 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1099 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1061 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1100 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact960 fact1099 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1101 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1071 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1102 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1101 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1103 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact963 fact1102 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1104 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1105 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1104 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1106 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic32 _ _ _ fact1061 fact1104 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1107 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1106 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1108 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact962 fact1101 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1109 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1110 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic37 _ _ _ fact1109 fact1072 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1111 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic22 _ _ _ fact389 fact1110 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1112 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact947 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1113 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1114 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1113 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1115 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact1113 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1116 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1115 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1117 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact1115 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1118 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic39 _ _ _ fact1083 fact1117 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1119 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic16 _ _ _ fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1120 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact1121 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic45 _ _ _ _ fact1088 fact1068 fact1120 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1122 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2165 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2165
theorem fact1123 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2164 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h2166 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1122
  propLogic25 _ _ _ fact1121 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1124 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic17 _ _ _ fact1123 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1125 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact1126 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1125 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1127 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2173 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h2174 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1122
  propLogic25 _ _ _ fact1126 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1128 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic17 _ _ _ fact1127 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1129 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2179 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h2180 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1122
  propLogic50 _ _ _ _ _ _ _ fact441 fact1047 fact1050 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1130 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1053 fact1129 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1131 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic13 _ _ _ fact950 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1132 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2187 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h2188 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1122
  propLogic44 _ _ _ _ _ fact376 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1133 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic17 _ _ _ fact1132 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1134 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1135 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact442 fact1134 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1136 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact958 fact1135 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1137 : ¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2197 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h2198 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1122
  propLogic25 _ _ _ fact1125 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1138 : ¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic17 _ _ _ fact1137 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1139 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1047 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1140 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact446 fact1139 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1141 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact963 fact1140 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1142 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1143 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact410 fact1048 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1144 : TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1142 fact1143 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1145 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact392 fact1069 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1146 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact390 fact1145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1147 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact445 fact1047 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1148 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact962 fact1147 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1149 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact403 fact1046 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1150 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1149 fact1143 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1151 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact401 fact1150 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1152 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1153 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact457 fact1049 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1154 : TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1152 fact1153 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1155 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact1156 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2231 : Nonempty TopologyByExample.PosetTwoZeros := condition377
  have _h2232 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1122
  propLogic25 _ _ _ fact1155 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1157 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic17 _ _ _ fact1156 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1158 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact433 fact1088 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1159 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact431 fact1158 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1160 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact1152 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1161 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ fact1153 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1162 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact1160 fact1161 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1163 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact1051 fact1055 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1164 : TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact1059 fact1063 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1165 : CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact1134 fact1098 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1166 : ¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic17 _ _ _ fact1066 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1167 : FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact1069 fact1073 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1168 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact1076 fact1079 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1169 : SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact1068 fact1111 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1170 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic17 _ _ _ fact1086 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1171 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact1088 fact1090 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1172 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic17 _ _ _ fact1092 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1173 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1174 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact1173 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1175 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1176 : RegularSpace Circle :=
  propLogic3 _ _ fact1175 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1177 : BaireSpace Circle :=
  propLogic21 _ _ _ fact1174 fact1176 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact1178 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1179 : LocallyCompactSpace Circle :=
  propLogic63 _ _ _ fact1178 fact1173 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact1180 : T2Space Circle :=
  propLogic3 _ _ fact1175 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1181 : TopologyByExample.KCSpace Circle :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact1182 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic3 _ _ fact1181 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1183 : Nonempty Circle := by
  have h2280 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h2280
theorem fact1184 : BaireSpace (Circle × Circle) :=
  have _h2281 : Nonempty Circle := condition1183
  have _h2282 : Nonempty Circle := condition1183
  propLogic64 _ _ _ _ _ fact1177 fact1179 fact1182 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1185 : T2Space (Circle × Circle) :=
  propLogic65 _ _ fact1180 fact1180 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1186 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic0 _ _ fact1185 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1187 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1188 : CompactSpace (Circle × Circle) :=
  propLogic65 _ _ fact1173 fact1173 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1189 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1190 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact1189 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1191 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1192 : ¬(Countable Circle) :=
  propLogic66 _ _ _ fact1190 fact1191 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact1193 : ¬(Countable (Circle × Circle)) :=
  have _h2297 : Nonempty Circle := condition1183
  have _h2298 : Nonempty Circle := condition1183
  propLogic67 _ _ fact1192 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1194 : T1Space Circle :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1195 : TopologyByExample.DSpace Circle :=
  propLogic0 _ _ fact1194 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact1196 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic65 _ _ fact1195 fact1195 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1197 : TopologyByExample.SoberSpace Circle :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact1198 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic65 _ _ fact1197 fact1197 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1199 : TopologyByExample.TDSpace Circle :=
  propLogic0 _ _ fact1194 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact1200 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic65 _ _ fact1199 fact1199 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1201 : TopologicalSpace.SeparableSpace Circle :=
  propLogic63 _ _ _ fact1178 fact1173 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1202 : T0Space Circle :=
  propLogic63 _ _ _ fact1201 fact1191 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1203 : T0Space (Circle × Circle) :=
  propLogic65 _ _ fact1202 fact1202 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1204 : T1Space (Circle × Circle) :=
  propLogic65 _ _ fact1194 fact1194 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1205 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic3 _ _ fact1198 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Circle × Circle)))
theorem fact1206 : ¬(T1Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic2 _ _ fact1155 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1207 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic2 _ _ fact1206 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1208 : ¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1207 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1209 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
theorem fact1210 : ¬(T2Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic2 _ _ fact1206 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1211 : ¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic35 _ _ _ fact1047 fact1125 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
