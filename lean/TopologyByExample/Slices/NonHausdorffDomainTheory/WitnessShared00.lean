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
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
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
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.ThomasPlank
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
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
theorem fact0 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact1 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact2 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact3 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact4 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact5 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact6 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact7 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact8 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact9 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact10 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact11 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact12 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact13 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact14 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact15 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact16 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact17 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact18 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact20 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact21 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact22 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact23 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic4 _ _ _ _ fact7 fact11 fact17 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact25 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ _ fact22 fact24 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact27 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact28 : BaireSpace TopologyByExample.ArensFort :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact29 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact30 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact31 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact32 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact33 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact34 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact35 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact36 : T0Space TopologyByExample.ArensFort :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact37 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact38 : T1Space TopologyByExample.ArensFort :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact39 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic6 _ _ _ _ fact26 fact38 fact31 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact40 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem fact41 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
theorem fact42 : ¬(AlexandrovDiscrete TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact43 : Countable TopologyByExample.ArensSpace := inferInstance
theorem fact44 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact45 : ¬(TopologyByExample.CSpace TopologyByExample.ArensSpace) :=
  propLogic7 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact46 : ¬(TopologyByExample.BSpace TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ArensSpace)))
theorem fact47 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact48 : BaireSpace TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensSpace)))
theorem fact49 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact50 : T0Space TopologyByExample.ArensSpace :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact51 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic8 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem fact52 : T2Space TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem fact53 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
theorem fact54 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem fact55 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact56 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact57 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := by
  have h75 : (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ArensSpace)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h72 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic5 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact56 fact41 h75
  exact h72
theorem fact58 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic9 _ _ _ _ fact52 fact43 fact57 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact59 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic10 _ _ _ _ fact43 fact52 fact44 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact60 : ¬(PrespectralSpace TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact61 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensSpace)))
theorem fact62 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) :=
  propLogic11 _ _ _ fact61 fact59 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact63 : T1Space TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact64 : TopologyByExample.DSpace TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ArensSpace)))
theorem fact65 : ¬(Finite TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact66 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact67 : TopologyByExample.TDSpace TopologyByExample.ArensSpace :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ArensSpace)))
theorem fact68 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace) :=
  propLogic12 _ _ _ fact67 fact42 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ArensSpace)))
theorem fact69 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ArensSpace)))
theorem fact70 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h101 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h102 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h101
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h102
  (by
    let X := ℝ
    let h_continuum := h101
    let h_uncountable := h102
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact71 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact72 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact73 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact74 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact75 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact76 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic13 _ _ _ fact73 fact75 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact77 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact78 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact79 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact80 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact81 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact82 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact83 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact84 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact85 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h124 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h125 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h124
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h125
  (by
    let X := ℝ
    let h_continuum := h124
    let h_uncountable := h125
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h127 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h128 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h127
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h128
  have h129 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h127
    let h_uncountable := h128
    exact (inferInstance))
  let : Infinite ℝ := h129
  (by
    let X := ℝ
    let h_continuum := h127
    let h_uncountable := h128
    let h_infinite := h129
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact87 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic14 _ _ _ _ fact72 fact85 fact86 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact88 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact89 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact90 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact91 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic12 _ _ _ fact91 fact71 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact93 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact94 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h144 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h145 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h144
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h145
  have h146 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h144
    let h_uncountable := h145
    exact (inferInstance))
  let : Infinite ℝ := h146
  (by
    let X := ℝ
    let h_continuum := h144
    let h_uncountable := h145
    let h_infinite := h146
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact95 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact96 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic5 _ _ _ fact93 fact95 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact97 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
theorem fact98 : T2Space TopologyByExample.ErdosSpace :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
theorem fact99 : T1Space TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
theorem fact100 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
theorem fact101 : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact102 : ¬(AlexandrovDiscrete TopologyByExample.ErdosSpace) :=
  propLogic15 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
theorem fact103 : TopologyByExample.KCSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ErdosSpace)))
theorem fact104 : ¬(PrespectralSpace TopologyByExample.ErdosSpace) :=
  propLogic7 _ _ _ fact103 fact100 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact105 : ¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
theorem fact106 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) := TopologyByExample.ErdosSpace.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition107 : Nonempty TopologyByExample.ErdosSpace := by
  have h166 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h166
theorem fact108 : ¬(BaireSpace TopologyByExample.ErdosSpace) :=
  have _h167 : Nonempty TopologyByExample.ErdosSpace := condition107
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ErdosSpace)))
theorem fact109 : SecondCountableTopology TopologyByExample.ErdosSpace := inferInstance
theorem fact110 : LindelofSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosSpace)))
theorem fact111 : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
theorem fact112 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic16 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact113 : ¬(LocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact114 : ¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact115 : TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ErdosSpace)))
theorem fact116 : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact117 : TopologyByExample.SoberSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ErdosSpace)))
theorem fact118 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic11 _ _ _ fact117 fact113 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact119 : ¬(Countable TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact120 : TopologyByExample.DSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ErdosSpace)))
theorem fact121 : ¬(Finite TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact122 : FirstCountableTopology TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosSpace)))
theorem fact123 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact124 : TopologyByExample.TDSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ErdosSpace)))
theorem fact125 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace) :=
  propLogic12 _ _ _ fact124 fact102 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ErdosSpace)))
theorem fact126 : T0Space TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
theorem fact127 : TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ErdosSpace)))
theorem fact128 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact129 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact130 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact131 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact128 fact130 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact132 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact133 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact134 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact135 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact136 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact137 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact138 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic17 _ _ _ fact137 fact128 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact139 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact138 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact140 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact141 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact142 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact140 fact141 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact143 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic18 _ _ _ _ fact136 fact139 fact142 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact144 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact130 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact145 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic19 _ _ _ fact143 fact144 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact146 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact147 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic17 _ _ _ fact132 fact128 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact148 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact149 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact150 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact151 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact138 fact141 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact152 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact153 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact154 : PreconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact155 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact156 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact155 fact133 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact157 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact158 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact159 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic17 _ _ _ fact132 fact128 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact160 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact159 fact130 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact161 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact162 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact163 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic21 _ _ _ fact137 fact128 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact164 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact163 fact130 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact165 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact166 : ¬(TotallyDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic16 _ _ _ fact154 fact130 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact167 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic13 _ _ _ fact128 fact166 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact168 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact169 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact168 fact131 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact170 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact171 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact172 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact173 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact174 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact175 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic5 _ _ _ fact172 fact174 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact176 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact177 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact178 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact179 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact180 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic7 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact181 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact182 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact183 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact184 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact185 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact186 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact187 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact188 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact189 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact190 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact191 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact192 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact193 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact194 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact195 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact196 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact197 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact195 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact198 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact199 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact198 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact200 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ _ fact196 fact199 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact201 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
theorem fact202 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
theorem fact203 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
theorem fact204 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
theorem fact205 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
theorem fact206 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic22 _ _ _ fact204 fact205 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact207 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact208 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact209 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
theorem fact210 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
theorem fact211 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
theorem fact212 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
theorem fact213 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
theorem fact214 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact215 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
theorem fact216 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact217 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact218 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
theorem fact219 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
theorem fact220 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic11 _ _ _ fact219 fact207 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact221 : T1Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
theorem fact222 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
theorem fact223 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic13 _ _ _ fact221 fact222 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
theorem fact224 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact225 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h347 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h346 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact218 fact201 h347
  exact h346
theorem fact226 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic15 _ _ _ fact221 fact225 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
theorem fact227 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
theorem fact228 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
theorem fact229 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
theorem fact230 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
theorem fact231 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic12 _ _ _ fact230 fact203 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
theorem fact232 : T0Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
theorem fact233 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
theorem fact234 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
theorem fact235 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact236 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact237 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact238 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact239 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact240 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact241 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact242 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact243 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact244 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact245 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact246 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact247 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact248 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact249 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic12 _ _ _ fact239 fact247 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact250 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact251 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic21 _ _ _ fact245 fact248 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact252 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact253 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic22 _ _ _ fact252 fact246 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact254 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact253 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact255 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic8 _ _ _ fact252 fact235 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact256 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact257 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact258 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact259 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic5 _ _ _ fact252 fact258 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact260 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact261 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact262 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact263 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact264 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic7 _ _ _ fact262 fact263 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
theorem fact265 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
theorem fact266 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact267 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact268 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact269 : Countable ℚ := inferInstance
theorem fact270 : SigmaCompactSpace ℚ :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact271 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact272 : T2Space ℚ :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact273 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact274 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact275 : ¬(BaireSpace ℚ) :=
  propLogic24 _ _ _ _ _ fact268 fact270 fact272 fact274 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact276 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic25 _ _ _ _ _ _ _ _ _ _ fact275 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact277 : CompactSpace (OnePoint ℚ) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact278 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic27 _ _ _ _ _ _ _ _ _ _ fact274 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact279 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact280 : T1Space ℚ :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact281 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic28 _ _ _ _ fact280 fact273 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem fact282 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic29 _ _ _ _ _ _ _ _ _ _ fact272 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact283 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic11 _ _ _ fact282 fact278 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact284 : T1Space (OnePoint ℚ) :=
  propLogic30 _ _ fact280 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact285 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
theorem fact286 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact287 : ¬(Finite ℚ) :=
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact288 : ¬(Finite (OnePoint ℚ)) :=
  propLogic31 _ _ fact287 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
theorem fact289 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact290 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic32 _ _ fact290 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℚ)))
theorem fact292 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
theorem fact293 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic12 _ _ _ fact292 fact261 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
theorem fact294 : T0Space ℚ :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact295 : T0Space (OnePoint ℚ) :=
  propLogic30 _ _ fact294 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact296 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic33 _ _ _ fact273 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact297 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ fact272 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact298 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem fact299 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact1 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact300 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact3 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact301 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact4 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact302 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact2 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact303 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact6 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact304 : PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact8 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact305 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact10 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact306 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact13 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact307 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact14 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact308 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition309 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h480 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h480
theorem fact310 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h481 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact311 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact9 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact312 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact18 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact313 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact19 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact314 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact20 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact315 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact21 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact316 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact22 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact317 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h496 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact318 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h499 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact319 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic35 _ _ fact15 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact320 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h504 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact321 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h510 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h510
  (by
    let X := ℕ
    let h_infinite := h510
    exact (inferInstance))
theorem fact322 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h512 : Countable ℕ := inferInstance
  let : Countable ℕ := h512
  have h513 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h513
  (by
    let X := ℕ
    let h_countable := h512
    let h_infinite := h513
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact323 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic38 _ _ _ fact321 fact322 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact324 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact325 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact324 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact326 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact327 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact329 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact330 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact327 fact329 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact331 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact332 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact331 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact333 : Countable (CofiniteTopology ℕ) :=
  have h532 : Countable ℕ := inferInstance
  let : Countable ℕ := h532
  (by
    let X := ℕ
    let h_countable := h532
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact334 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h534 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h534
  (by
    let X := ℕ
    let h_infinite := h534
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact335 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic39 _ _ _ _ fact333 fact326 fact334 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition336 : Nonempty (CofiniteTopology ℕ) := by
  have h537 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h537
  have h536 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h537
    exact (inferInstance))
  exact h536
theorem fact337 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h538 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact338 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact337 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact339 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact330 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact340 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact341 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact342 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact341 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact343 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact344 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact343 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact345 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact346 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact345 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact347 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact346 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact348 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact333 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact349 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact327 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact350 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact351 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact350 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact352 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact353 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact352 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact354 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h570 : Countable ℕ := inferInstance
  let : Countable ℕ := h570
  (by
    let X := ℕ
    let h_countable := h570
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact355 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact356 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact355 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact357 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h574 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact358 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact345 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact359 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact360 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic12 _ _ _ fact359 fact324 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact361 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact360 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact362 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact354 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact363 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact329 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact364 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact359 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact365 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact326 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact366 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact365 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact367 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h595 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact368 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h598 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact369 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact328 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact370 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h603 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact371 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact131 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact372 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact371 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact373 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact135 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact374 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact373 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact375 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact134 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact376 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact375 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact377 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact378 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ _ fact377 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact379 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact378 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact380 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact381 : ¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact149 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact382 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact381 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact383 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact156 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact384 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact383 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact385 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact386 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ _ fact385 fact137 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact387 : Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic36 _ _ fact386 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact388 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact389 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ _ fact388 fact157 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact390 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic36 _ _ fact389 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact391 : ¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact392 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact391 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact393 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact161 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact394 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact393 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact395 : ¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact396 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact395 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact397 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact165 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact398 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact397 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact399 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact169 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact400 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact399 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact401 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact170 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact402 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact401 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact403 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic40 _ _ _ fact171 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact404 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic35 _ _ fact403 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact405 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact406 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact405 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact407 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact408 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic8 _ _ _ fact406 fact407 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact409 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ _ fact408 fact168 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact410 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic36 _ _ fact409 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact411 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ _ fact406 fact172 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact412 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic36 _ _ fact411 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact413 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact414 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact413 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact415 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic21 _ _ _ fact414 fact388 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact416 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact417 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ _ fact416 fact155 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact418 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic36 _ _ fact417 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact419 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact420 : T2Space ℝ :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact421 : T1Space ℝ :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact422 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact423 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact422 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact424 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition425 : Nonempty ℝ := by
  have h701 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h701
theorem fact426 : ¬(Subsingleton ℝ) :=
  have _h702 : Nonempty ℝ := condition425
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact427 : ¬(DiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact423 fact426 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact428 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic15 _ _ _ fact421 fact427 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact429 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h706 : Nonempty ℝ := condition425
  have _h707 : Nonempty ℝ := condition425
  propLogic43 _ _ fact428 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact430 : TopologyByExample.KCSpace ℝ :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact431 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact432 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact433 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic16 _ _ _ fact423 fact432 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact434 : ¬(PrespectralSpace ℝ) :=
  propLogic7 _ _ _ fact430 fact433 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact435 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic0 _ _ fact434 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact436 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h720 : Nonempty ℝ := condition425
  have _h721 : Nonempty ℝ := condition425
  propLogic43 _ _ fact435 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact437 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact438 : BaireSpace ℝ :=
  propLogic1 _ _ fact437 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact439 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact440 : LocallyCompactSpace ℝ :=
  propLogic21 _ _ _ fact423 fact439 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact441 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic2 _ _ fact430 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact442 : BaireSpace (ℝ × ℝ) :=
  have _h730 : Nonempty ℝ := condition425
  have _h731 : Nonempty ℝ := condition425
  propLogic44 _ _ _ _ _ fact438 fact440 fact441 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact443 : TopologyByExample.TDSpace ℝ :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact444 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic12 _ _ _ fact443 fact428 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact445 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h738 : Nonempty ℝ := condition425
  have _h739 : Nonempty ℝ := condition425
  propLogic43 _ _ fact444 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact446 : T2Space (ℝ × ℝ) :=
  propLogic45 _ _ fact420 fact420 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact447 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact448 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact449 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h748 : Nonempty ℝ := condition425
  have _h749 : Nonempty ℝ := condition425
  propLogic43 _ _ fact431 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact450 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h752 : Nonempty ℝ := condition425
  have _h753 : Nonempty ℝ := condition425
  propLogic43 _ _ fact434 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact451 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact452 : ¬(Countable ℝ) :=
  propLogic23 _ _ _ fact451 fact426 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact453 : ¬(Countable (ℝ × ℝ)) :=
  have _h758 : Nonempty ℝ := condition425
  have _h759 : Nonempty ℝ := condition425
  propLogic43 _ _ fact452 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact454 : TopologyByExample.DSpace ℝ :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact455 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact454 fact454 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact456 : ¬(Finite ℝ) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact457 : ¬(Finite (ℝ × ℝ)) :=
  have _h768 : Nonempty ℝ := condition425
  have _h769 : Nonempty ℝ := condition425
  propLogic43 _ _ fact456 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact458 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact459 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h774 : Nonempty ℝ := condition425
  have _h775 : Nonempty ℝ := condition425
  propLogic43 _ _ fact458 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact460 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic12 _ _ _ fact443 fact428 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h780 : Nonempty ℝ := condition425
  have _h781 : Nonempty ℝ := condition425
  propLogic46 _ _ _ fact460 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact462 : TopologyByExample.SoberSpace ℝ :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact463 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact462 fact462 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact464 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact443 fact443 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact465 : T0Space ℝ :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact466 : T0Space (ℝ × ℝ) :=
  propLogic45 _ _ fact465 fact465 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact467 : T1Space (ℝ × ℝ) :=
  propLogic45 _ _ fact421 fact421 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact468 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact463 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
theorem fact469 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h798 : Nonempty ℝ := condition425
  have _h799 : Nonempty ℝ := condition425
  propLogic43 _ _ fact433 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact470 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h803 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h804 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h803
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h803
    let h_countable_bounded := h804
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact471 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact472 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact471 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact473 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact471 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact474 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact475 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact476 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic21 _ _ _ fact474 fact475 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact477 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact476 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition478 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h816 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h817 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h816
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h817
  have h815 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h816
    let h_nonempty := h817
    exact (inferInstance))
  exact h815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition479 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h819 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h819
theorem fact480 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h818 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic47 _ _ _ _ _ _ _ fact470 fact472 fact477 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact481 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact482 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h823 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h824 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic48 _ _ _ _ _ fact481 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact483 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h828 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h828
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact484 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact485 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic49 _ _ _ fact483 fact484 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact486 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact487 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact488 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h835 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h835
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h835
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact489 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic50 _ _ _ _ fact486 fact487 fact488 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact490 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact491 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic49 _ _ _ fact489 fact490 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact492 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact493 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h839 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h840 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic41 _ _ _ fact492 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact494 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact488 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact495 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact471 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact496 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic49 _ _ _ fact494 fact495 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact497 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact486 fact492 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact498 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact497 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact499 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h853 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h854 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic51 _ _ _ fact498 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact500 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic21 _ _ _ fact490 fact495 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact501 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic49 _ _ _ fact488 fact500 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact502 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact497 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact503 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h863 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h864 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic41 _ _ _ fact502 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact504 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic8 _ _ _ fact486 fact487 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact505 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact506 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic8 _ _ _ fact505 fact471 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact507 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic49 _ _ _ fact504 fact506 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact508 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic49 _ _ _ fact486 fact505 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact509 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact510 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h877 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h878 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic41 _ _ _ fact509 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact511 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact509 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact512 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h883 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic41 _ _ _ fact511 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact513 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h887 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h888 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic52 _ _ _ _ _ fact497 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact514 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact515 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact514 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact517 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact518 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic16 _ _ _ fact515 fact517 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact519 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact518 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact520 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact521 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h902 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition478
  have _h903 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition479
  propLogic41 _ _ _ fact520 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact522 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact523 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact524 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact525 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic15 _ _ _ fact522 fact524 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition526 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h911 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h912 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h911
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h912
  have h910 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h911
    let h_nonempty := h912
    exact (inferInstance))
  exact h910
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition527 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h914 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h914
theorem fact528 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h913 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h915 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact525 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact529 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact530 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact531 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h920 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h921 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact530 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact532 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h925 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h925
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact533 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact534 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact535 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact536 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact535 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact537 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h930 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h931 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic47 _ _ _ _ _ _ _ fact532 fact534 fact536 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact538 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h934 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h935 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact529 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact539 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact540 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h938 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h939 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic48 _ _ _ _ _ fact539 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact541 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h943 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h943
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact542 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact543 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic49 _ _ _ fact541 fact542 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact544 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact545 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact544 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact546 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic49 _ _ _ fact545 fact533 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact547 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact548 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact547 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact549 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact548 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact550 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact551 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic49 _ _ _ fact549 fact550 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact552 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact553 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h959 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h960 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact552 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact554 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact555 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h963 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h964 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic41 _ _ _ fact554 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact556 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact552 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact557 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h969 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h970 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact556 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact558 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact547 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact559 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact560 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact561 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic49 _ _ _ fact558 fact560 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact562 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact539 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact563 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h981 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h982 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic53 _ _ _ fact562 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact564 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic49 _ _ _ fact548 fact534 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact565 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact566 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h987 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h988 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact565 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact567 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact568 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h991 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h992 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic54 _ _ _ _ _ fact567 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact569 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h997 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h997
  have h998 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h997
    let h_countable_bounded := h998
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact570 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact571 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1000 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic32 _ _ fact570 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact572 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact573 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ _ fact572 fact554 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact574 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact573 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact575 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1008 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic41 _ _ _ fact574 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact576 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact572 fact547 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact577 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact578 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic49 _ _ _ fact576 fact577 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact579 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact580 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic49 _ _ _ fact572 fact579 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact581 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact554 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact582 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1024 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1025 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic41 _ _ _ fact581 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact583 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact562 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact584 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1030 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1031 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact583 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact585 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1034 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1035 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic52 _ _ _ _ _ fact573 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact586 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1038 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1039 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition527
  propLogic40 _ _ _ fact523 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact587 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact588 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact587 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition589 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1045 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1045
theorem fact590 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1044 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1046 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact588 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact591 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact592 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact593 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1051 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1052 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact592 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact594 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact595 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact594 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact596 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact595 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact597 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact598 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact597 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact599 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h1061 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1062 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic47 _ _ _ _ _ _ _ fact532 fact596 fact598 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact600 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1065 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1066 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact591 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact601 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact544 fact594 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact602 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ fact601 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact603 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact594 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact604 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact541 fact603 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact605 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact545 fact595 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact606 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact607 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact549 fact606 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact608 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact609 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1085 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1086 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact608 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact610 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1089 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1090 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact554 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact611 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact612 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact613 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1095 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1096 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact612 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact614 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1099 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  propLogic32 _ _ fact587 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact615 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact573 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact616 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1104 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1105 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic51 _ _ _ fact615 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact617 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact548 fact596 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact618 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1110 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1111 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic52 _ _ _ _ _ fact611 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact619 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1114 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic32 _ _ fact570 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact620 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1117 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1118 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact574 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact621 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact622 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1121 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1122 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact621 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact623 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact624 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact572 fact623 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact625 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1127 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1128 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact581 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact626 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact581 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact627 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1133 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1134 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact626 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact628 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1137 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1138 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic52 _ _ _ _ _ fact573 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact629 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact630 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact629 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact631 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact630 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact632 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact633 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact631 fact632 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact634 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact633 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact635 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1152 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition526
  have _h1153 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact634 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact636 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1156 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1157 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact324 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact637 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1160 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1161 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact331 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact638 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1164 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1165 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic55 _ _ _ _ _ _ _ fact337 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact639 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1168 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1169 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact330 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact640 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact340 fact594 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact641 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ fact640 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact642 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact643 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact642 fact603 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact644 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact343 fact595 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact645 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact346 fact606 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact646 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact647 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1183 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1184 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact646 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact648 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic49 _ _ _ fact623 fact598 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact649 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact327 fact648 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact650 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1191 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1192 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact352 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact651 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1195 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic32 _ _ fact587 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact652 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact653 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1200 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1201 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic51 _ _ _ fact652 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact654 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact345 fact596 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact655 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1206 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1207 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic52 _ _ _ _ _ fact360 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact656 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact587 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact657 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1212 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic32 _ _ fact656 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact658 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1215 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1216 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact329 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact659 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1219 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1220 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact621 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact660 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact365 fact623 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact661 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact621 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact662 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1227 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1228 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact661 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact663 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1232 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1232
  (by
    let X := ℕ
    let h_infinite := h1232
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact664 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1233 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1234 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact663 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact665 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1237 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1238 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic52 _ _ _ _ _ fact328 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact666 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact667 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1242 : Nonempty (CofiniteTopology ℕ) := condition336
  propLogic56 _ _ _ _ _ _ fact642 fact354 fact326 fact334 fact666 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact668 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1244 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1245 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact667 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition669 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1248 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1248
theorem fact670 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1249 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1250 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact588 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact671 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1253 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1254 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact592 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact672 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1257 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1258 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic55 _ _ _ _ _ _ _ fact237 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact673 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1261 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1262 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact591 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact674 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact239 fact594 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact675 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ fact674 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact676 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact241 fact603 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact677 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact242 fact595 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact678 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact244 fact606 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact679 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1275 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1276 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact646 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact680 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1279 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1280 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact246 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact681 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1283 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1284 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact247 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact682 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1287 : Nonempty TopologyByExample.NatUpperSpace := condition669
  propLogic32 _ _ fact587 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact683 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1290 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1291 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic51 _ _ _ fact249 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact684 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact243 fact596 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact685 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact686 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1296 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1297 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic54 _ _ _ _ _ fact685 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact687 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1300 : Nonempty TopologyByExample.NatUpperSpace := condition669
  propLogic32 _ _ fact656 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact688 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1303 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1304 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact254 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact689 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1307 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1308 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic40 _ _ _ fact621 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact690 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic49 _ _ _ fact252 fact623 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact691 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1313 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1314 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact256 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact692 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1317 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1318 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact257 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact693 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1321 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1322 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic52 _ _ _ _ _ fact253 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact694 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1325 : Nonempty TopologyByExample.NatUpperSpace := condition669
  have _h1326 : Nonempty TopologyByExample.SpecRealSpace := condition589
  propLogic41 _ _ _ fact259 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition695 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1329 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1329
theorem fact696 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1330 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1331 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic57 _ _ _ _ _ _ _ fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact697 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1334 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1335 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic58 _ _ _ _ _ fact377 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact698 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact413 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact699 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic59 _ _ _ fact698 fact8 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact700 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact701 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact700 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact702 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic59 _ _ _ fact701 fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact703 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic59 _ _ _ fact388 fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact704 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1350 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  propLogic32 _ _ fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact705 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1353 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1354 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic60 _ _ _ fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact706 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic59 _ _ _ fact700 fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact707 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1359 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  propLogic32 _ _ fact19 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact708 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1362 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1363 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic61 _ _ _ fact20 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact709 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic59 _ _ _ fact408 fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact710 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic59 _ _ _ fact406 fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact711 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact712 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact713 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact712 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact714 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ _ _ fact385 fact711 fact713 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact715 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1374 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1375 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic62 _ _ _ fact714 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact716 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1378 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1379 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic61 _ _ _ fact23 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact717 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1382 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1383 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic63 _ _ _ _ _ fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact718 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1386 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1387 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition309
  propLogic61 _ _ _ fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact719 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact720 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact719 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition721 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h1393 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h1393
theorem fact722 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1392 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1394 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic61 _ _ _ fact720 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact723 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact724 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact725 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact724 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact726 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact725 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact727 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact728 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic21 _ _ _ fact725 fact727 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact729 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact728 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact730 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have _h1407 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1408 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic64 _ _ _ _ _ _ _ fact723 fact726 fact729 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact731 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact414 fact725 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact732 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1413 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1414 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic58 _ _ _ _ _ fact377 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact733 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact734 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact735 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ fact734 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact736 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact733 fact735 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact737 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic1 _ _ fact726 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact738 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact701 fact737 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact739 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact740 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1425 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1426 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic61 _ _ _ fact739 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact741 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact388 fact727 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact742 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact739 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact743 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1433 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1434 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic61 _ _ _ fact742 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact744 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1437 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  propLogic32 _ _ fact719 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact745 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ _ fact734 fact742 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact746 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1442 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1443 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic60 _ _ _ fact745 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact747 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact700 fact726 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact748 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact749 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1450 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1451 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic62 _ _ _ fact748 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact750 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic21 _ _ _ fact731 fact741 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact751 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact719 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact752 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1458 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  propLogic32 _ _ fact751 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact753 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact415 fact728 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact754 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact755 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1463 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1464 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic61 _ _ _ fact754 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact756 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact757 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact406 fact756 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact758 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact754 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact759 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1471 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1472 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic61 _ _ _ fact758 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact760 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact761 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1477 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1478 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic61 _ _ _ fact760 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact762 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic2 _ _ fact753 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact763 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact760 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact764 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic5 _ _ _ fact756 fact763 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact765 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1487 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1488 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition721
  propLogic61 _ _ _ fact764 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact766 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact767 : ¬(Subsingleton Bool) :=
  have h1497 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1497
  (by
    let X := Bool
    let h_nontrivial := h1497
    exact (not_subsingleton X))
theorem fact768 : ¬(PreconnectedSpace Bool) :=
  propLogic7 _ _ _ fact766 fact767 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact769 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic3 _ _ fact768 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact770 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic65 _ _ _ fact769 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact771 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic0 _ _ fact770 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact772 : ¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact771 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact773 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact766 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact774 : T2Space Bool :=
  propLogic2 _ _ fact773 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact775 : T1Space Bool :=
  propLogic1 _ _ fact774 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact776 : T1Space (ℕ → Bool) :=
  propLogic36 _ _ fact775 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact777 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact778 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic12 _ _ _ fact777 fact771 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact779 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic0 _ _ fact778 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact780 : ¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact779 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact781 : ¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact778 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact782 : T2Space (ℕ → Bool) :=
  propLogic36 _ _ fact774 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact783 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact784 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
theorem fact785 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact786 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact340 fact785 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact787 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic1 _ _ fact786 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact788 : TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact784 fact787 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact789 : Finite Bool :=
  have h1537 : Finite Bool := inferInstance
  let : Finite Bool := h1537
  (by
    let X := Bool
    let h_finite := h1537
    exact (inferInstance))
theorem fact790 : CompactSpace Bool :=
  propLogic1 _ _ fact789 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact791 : CompactSpace (ℕ → Bool) :=
  propLogic36 _ _ fact790 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact792 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact785 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact793 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact642 fact792 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact794 : CompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact791 fact793 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact795 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact766 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact796 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic36 _ _ fact795 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact797 : RegularSpace Bool :=
  propLogic2 _ _ fact773 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact798 : RegularSpace (ℕ → Bool) :=
  propLogic36 _ _ fact797 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact799 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic68 _ _ fact790 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact800 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic49 _ _ _ fact798 fact799 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact801 : PrespectralSpace (ℕ → Bool) :=
  propLogic59 _ _ _ fact796 fact800 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact802 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact803 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact802 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact804 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact343 fact803 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact805 : PrespectralSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact801 fact804 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact806 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact800 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact807 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact802 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact808 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact807 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact809 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact808 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact810 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact346 fact809 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact811 : TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact806 fact810 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact812 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact813 : ¬(Countable ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact812 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact814 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic1 _ _ fact776 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
theorem fact815 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact816 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact327 fact815 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact817 : TopologyByExample.DSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact814 fact816 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact818 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact812 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact819 : ¬(Finite ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact818 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact820 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact821 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact820 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact822 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact821 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact823 : FirstCountableTopology (ℕ → Bool) :=
  propLogic36 _ _ fact822 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact824 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact825 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic69 _ _ _ fact824 fact807 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact826 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact825 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact827 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact355 fact826 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact828 : FirstCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact823 fact827 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact829 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact345 fact808 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact830 : LocallyCompactSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact800 fact829 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact831 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact766 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact832 : T0Space Bool :=
  propLogic2 _ _ fact831 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact833 : T0Space (ℕ → Bool) :=
  propLogic36 _ _ fact832 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact834 : SecondCountableTopology (ℕ → Bool) :=
  propLogic36 _ _ fact821 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic70 _ _ _ _ fact833 fact834 fact812 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact836 : ¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact835 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact837 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic12 _ _ _ fact777 fact771 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact838 : ¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact837 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact839 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact354 fact825 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact840 : SecondCountableTopology ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact834 fact839 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition841 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1630 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1630
theorem fact842 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1629 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1631 : Nonempty TopologyByExample.NatTopScottSpace := condition841
  propLogic41 _ _ _ fact329 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact843 : ¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic71 _ _ _ fact842 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact844 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact845 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1636 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1637 : Nonempty TopologyByExample.NatTopScottSpace := condition841
  propLogic40 _ _ _ fact844 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact846 : ¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic71 _ _ _ fact845 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact847 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact848 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact365 fact847 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact849 : T0Space ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic67 _ _ _ fact833 fact848 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact850 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1646 : Nonempty (CofiniteTopology ℕ) := condition336
  have _h1647 : Nonempty TopologyByExample.NatTopScottSpace := condition841
  propLogic52 _ _ _ _ _ fact328 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact851 : ¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic71 _ _ _ fact850 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact852 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact853 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact852 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact854 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact853 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact855 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact856 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic72 _ _ _ fact854 fact855 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact857 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1660 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1660
  have h1661 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1660
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1661
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1660
    let h_infinite := h1661
    exact (Infinite.not_finite))
theorem fact858 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact852 fact857 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact859 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic62 _ _ _ fact858 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact860 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact861 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact860 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact862 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact863 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic49 _ _ _ fact861 fact862 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact864 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact863 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact865 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact866 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact865 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact867 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact866 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact868 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic72 _ _ _ fact864 fact867 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact869 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1682 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1682
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1682
    exact (not_countable))
theorem fact870 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic62 _ _ _ fact869 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact871 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact872 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact871 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact873 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic62 _ _ _ fact857 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact874 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact875 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact876 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic12 _ _ _ fact874 fact875 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact877 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact876 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact878 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic72 _ _ _ fact863 fact866 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact879 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact880 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic62 _ _ _ fact879 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact881 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact882 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact883 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic49 _ _ _ fact881 fact882 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact884 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact883 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact885 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact884 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact886 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact860 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact887 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact886 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact888 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact887 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact889 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic21 _ _ _ fact885 fact888 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact890 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact891 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic72 _ _ _ fact889 fact890 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact892 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact893 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact892 fact869 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact894 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic62 _ _ _ fact893 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact895 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact896 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic22 _ _ _ fact895 fact871 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact897 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact898 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact897 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact899 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact892 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact900 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic72 _ _ _ fact899 fact895 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact901 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact902 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact901 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact903 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact901 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact904 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact903 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact905 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact896 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact906 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact903 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact907 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic5 _ _ _ fact895 fact906 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact908 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact907 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact909 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact910 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact911 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact912 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic73 _ _ _ _ fact909 fact910 fact911 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact913 : ¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact912 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact914 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact915 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ fact914 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact916 : ¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact915 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact917 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact918 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact917 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact919 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact920 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic21 _ _ _ fact917 fact919 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact921 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact920 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact922 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic49 _ _ _ fact918 fact921 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact923 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic72 _ _ _ fact854 fact922 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact924 : TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic72 _ _ _ fact885 fact917 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact925 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact886 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact926 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact925 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact927 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact928 : TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic72 _ _ _ fact926 fact927 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact929 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic62 _ _ _ fact858 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact930 : ¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact914 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact931 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic1 _ _ fact918 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact932 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic72 _ _ _ fact864 fact931 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact933 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic62 _ _ _ fact869 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact934 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic62 _ _ _ fact857 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact935 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact936 : ¬(T1Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact935 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact937 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact938 : ¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ fact937 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact939 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact938 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact940 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic72 _ _ _ fact863 fact918 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact941 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic62 _ _ _ fact879 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact942 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic21 _ _ _ fact917 fact919 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact943 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic72 _ _ _ fact889 fact942 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact944 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic62 _ _ _ fact893 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact945 : ¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact935 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact946 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic72 _ _ _ fact899 fact909 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact947 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact936 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact948 : ¬(T2Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact949 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact948 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact950 : ¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic20 _ _ _ fact918 fact914 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact951 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact950 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact952 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact953 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact954 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic11 _ _ _ fact952 fact953 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact955 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic40 _ _ _ fact954 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact956 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact957 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact958 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic40 _ _ _ fact957 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact959 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact960 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact961 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact962 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact960 fact961 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact963 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic40 _ _ _ fact956 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact964 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact965 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact966 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact965 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact967 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact966 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact968 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact969 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact968 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact970 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact969 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact971 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact972 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact973 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact970 fact972 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact974 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact968 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact975 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic1 _ _ fact974 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact976 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact977 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact978 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact975 fact977 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact979 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact966 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact980 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact979 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact981 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact968 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact982 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact983 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact982 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact984 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact981 fact983 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact985 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact986 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact964 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact987 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact988 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact985 fact987 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact989 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic23 _ _ _ fact970 fact988 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact990 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact989 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact991 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact974 fact976 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact992 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact966 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact993 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact992 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact994 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact969 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact995 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact996 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact994 fact995 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact997 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact998 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact996 fact997 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact999 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1000 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact999 fact981 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1001 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact1000 fact982 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1002 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic40 _ _ _ fact953 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1003 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact959 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1004 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact1003 fact952 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1005 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1006 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1005 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1007 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic16 _ _ _ fact985 fact1006 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1008 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact959 fact1007 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1009 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1008 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1010 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1011 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact985 fact999 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1012 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact1011 fact986 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1013 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact1010 fact1012 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1014 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1013 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1015 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact988 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1016 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic21 _ _ _ fact807 fact815 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1017 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact1016 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1018 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1922 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1923 : Nonempty TopologyByExample.NatTopScottSpace := condition841
  propLogic64 _ _ _ _ _ _ _ fact723 fact808 fact1017 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1019 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact855 fact1018 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1020 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1928 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1929 : Nonempty TopologyByExample.NatTopScottSpace := condition841
  propLogic58 _ _ _ _ _ fact377 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1021 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1022 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1023 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic59 _ _ _ fact385 fact824 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1024 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact1022 fact1023 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1025 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic62 _ _ _ fact871 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1026 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact865 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1027 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1028 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic59 _ _ _ fact1027 fact826 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1029 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact1026 fact1028 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1030 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic62 _ _ _ fact876 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1031 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic21 _ _ _ fact1022 fact1026 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1032 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic21 _ _ _ fact385 fact1027 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1033 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic59 _ _ _ fact1032 fact825 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1034 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact1031 fact1033 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1035 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic62 _ _ _ fact897 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1036 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1960 : Nonempty TopologyByExample.PosetTwoZeros := condition695
  have _h1961 : Nonempty TopologyByExample.NatTopScottSpace := condition841
  propLogic61 _ _ _ fact844 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1037 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1036 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1038 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic59 _ _ _ fact406 fact847 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1039 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact895 fact1038 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1040 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic62 _ _ _ fact901 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1041 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic62 _ _ _ fact903 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1042 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic62 _ _ _ fact896 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1043 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic62 _ _ _ fact907 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1044 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact722 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1045 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic72 _ _ _ fact855 fact730 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1046 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact865 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1047 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1046 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1048 : TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic72 _ _ _ fact1047 fact731 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1049 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact732 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1050 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact874 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1051 : CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic72 _ _ _ fact1050 fact736 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1052 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic72 _ _ _ fact867 fact738 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1053 : ¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact740 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1054 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact871 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1055 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact875 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1056 : ¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact744 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1057 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact876 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1058 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic72 _ _ _ fact866 fact747 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1059 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact749 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1060 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic72 _ _ _ fact890 fact750 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1061 : ¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact752 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1062 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact897 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1063 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact755 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1064 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic72 _ _ _ fact895 fact757 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1065 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact901 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1066 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact903 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1067 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact896 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1068 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic62 _ _ _ fact907 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1069 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic62 _ _ _ fact377 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1070 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic72 _ _ _ fact385 fact245 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1071 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1072 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic21 _ _ _ fact414 fact388 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1073 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic72 _ _ _ fact1072 fact250 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1074 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic72 _ _ _ fact406 fact252 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1075 : ¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact722 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1076 : ¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact915 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1077 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact922 fact730 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1078 : TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact917 fact731 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1079 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact732 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1080 : ¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact914 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1081 : TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact931 fact738 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1082 : TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact919 fact741 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1083 : ¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact744 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1084 : ¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact746 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1085 : LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact918 fact747 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1086 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact942 fact750 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1087 : TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact920 fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1088 : ¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact755 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1089 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact909 fact757 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1090 : ¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1091 : ¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact761 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1092 : TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic67 _ _ _ fact921 fact762 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1093 : ¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic71 _ _ _ fact765 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1094 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1095 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1096 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1097 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1098 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic12 _ _ _ fact971 fact1097 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1099 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1100 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic3 _ _ fact953 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1101 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic3 _ _ fact1100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1102 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic3 _ _ fact1101 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1103 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact1099 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1104 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic5 _ _ _ fact952 fact1102 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
