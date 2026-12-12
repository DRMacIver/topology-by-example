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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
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
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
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
public import TopologyByExample.Theorems.MultipleOriginArcs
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
theorem fact0 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem fact1 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
theorem fact2 : ¬(AlexandrovDiscrete TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact3 : Countable TopologyByExample.ArensSpace := inferInstance
theorem fact4 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact5 : ¬(TopologyByExample.CSpace TopologyByExample.ArensSpace) :=
  propLogic7 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact6 : ¬(TopologyByExample.BSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ArensSpace)))
theorem fact7 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact8 : BaireSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensSpace)))
theorem fact9 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact10 : T0Space TopologyByExample.ArensSpace :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact11 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic25 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem fact12 : T2Space TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem fact13 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
theorem fact14 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem fact15 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact16 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact17 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := by
  have h27 : (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ArensSpace)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h24 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic34 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact16 fact1 h27
  exact h24
theorem fact18 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic69 _ _ _ _ fact12 fact3 fact17 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact19 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic70 _ _ _ _ fact3 fact12 fact4 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact20 : ¬(PrespectralSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact21 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensSpace)))
theorem fact22 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) :=
  propLogic32 _ _ _ fact21 fact19 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact23 : T1Space TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact24 : TopologyByExample.DSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ArensSpace)))
theorem fact25 : ¬(Finite TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact26 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact27 : TopologyByExample.TDSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ArensSpace)))
theorem fact28 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace) :=
  propLogic9 _ _ _ fact27 fact2 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ArensSpace)))
theorem fact29 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ArensSpace)))
theorem fact30 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact31 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact32 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h55 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h55
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact33 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact34 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact35 : TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact36 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h61 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h61
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact37 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact38 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact39 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact40 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact41 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h73 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h73
  have h74 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h73
    let h_countable_bounded := h74
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact42 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact43 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact44 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact45 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact46 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact47 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact48 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact50 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact51 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact52 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ _ fact52 fact48 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact54 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact55 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact56 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic25 _ _ _ fact52 fact30 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact57 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact58 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact59 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact60 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact61 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact62 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact63 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ _ fact60 fact62 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact64 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact65 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact66 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact67 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact68 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact69 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact70 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ _ fact69 fact60 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact71 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact72 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact69 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact73 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact74 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact75 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic71 _ _ _ _ fact68 fact71 fact74 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact76 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact77 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic72 _ _ _ fact75 fact76 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact78 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ _ fact64 fact60 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact79 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact80 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact81 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact68 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact82 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ _ fact70 fact73 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact83 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic51 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact84 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact85 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact86 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ _ fact85 fact65 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact87 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact88 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact89 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ _ fact64 fact60 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact90 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact89 fact62 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact91 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact92 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact93 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact93 fact63 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact95 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact96 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact97 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact98 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact99 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact100 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ _ fact97 fact99 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact101 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact102 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact103 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact104 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact105 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic7 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact106 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact107 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact108 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact109 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact110 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact111 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact112 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact113 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact114 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact115 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact116 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact117 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact118 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact119 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact120 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact121 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact122 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact123 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact124 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact125 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic34 _ _ _ fact121 fact124 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact126 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact127 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact128 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact129 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact130 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact131 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact132 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact133 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact134 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact135 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact136 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact137 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact138 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact139 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact140 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic15 _ _ _ fact134 fact137 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact141 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic15 _ _ _ fact128 fact135 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact142 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact143 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic25 _ _ _ fact142 fact126 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact144 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact145 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact146 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact147 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact141 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact148 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic34 _ _ _ fact142 fact146 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact149 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact150 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact151 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact152 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic17 _ _ fact151 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact153 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort)) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact154 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact155 : Countable (OnePoint TopologyByExample.ArensFort) :=
  propLogic20 _ _ fact154 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ArensFort)))
theorem fact156 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact157 : ¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic17 _ _ fact156 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.ArensFort)))
theorem fact158 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic7 _ _ _ fact155 fact157 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact159 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic1 _ _ fact158 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact160 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact161 : BaireSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact162 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic73 _ _ fact161 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.ArensFort)))
theorem fact163 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact164 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic74 _ _ _ _ _ _ _ _ _ _ fact163 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact165 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact166 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact167 : T1Space TopologyByExample.ArensFort :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact168 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact169 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact170 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ _ _ fact166 fact167 fact169 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact171 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact172 : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic75 _ _ _ _ _ _ _ _ _ _ fact171 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact173 : ¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact174 : ¬(CompletelyRegularSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic76 _ _ _ _ fact167 fact170 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.ArensFort)))
theorem fact175 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ fact163 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact176 : ¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic32 _ _ _ fact175 fact172 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact177 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic20 _ _ fact167 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact178 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact179 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic2 _ _ _ fact167 fact169 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact180 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
theorem fact181 : ¬(Finite (OnePoint TopologyByExample.ArensFort)) :=
  propLogic18 _ _ fact180 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
theorem fact182 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact183 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact184 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensFort)))
theorem fact185 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic17 _ _ fact184 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
theorem fact186 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact187 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic9 _ _ _ fact186 fact153 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact188 : T0Space TopologyByExample.ArensFort :=
  propLogic5 _ _ fact160 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact189 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic20 _ _ fact188 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact190 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic78 _ _ _ fact170 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact191 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic79 _ _ _ _ _ _ _ _ _ _ fact163 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact192 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact193 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h307 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h307
  (by
    let X := ℕ
    let h_infinite := h307
    exact (inferInstance))
theorem fact194 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h309 : Countable ℕ := inferInstance
  let : Countable ℕ := h309
  have h310 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h310
  (by
    let X := ℕ
    let h_countable := h309
    let h_infinite := h310
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact195 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic50 _ _ _ fact193 fact194 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact196 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact197 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact196 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact198 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact199 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact200 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact201 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact202 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic51 _ _ _ fact199 fact201 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact203 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact202 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact204 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact203 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact205 : Countable (CofiniteTopology ℕ) :=
  have h329 : Countable ℕ := inferInstance
  let : Countable ℕ := h329
  (by
    let X := ℕ
    let h_countable := h329
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact206 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h331 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h331
  (by
    let X := ℕ
    let h_infinite := h331
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact207 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic52 _ _ _ _ fact205 fact198 fact206 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition208 : Nonempty (CofiniteTopology ℕ) := by
  have h334 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h334
  have h333 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h334
    exact (inferInstance))
  exact h333
theorem fact209 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h335 : Nonempty (CofiniteTopology ℕ) := condition208
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact210 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact209 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact211 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact202 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact212 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact213 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact214 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact213 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact215 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact216 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact215 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact217 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact215 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact218 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact219 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact218 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact220 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact205 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact221 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact199 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact222 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact223 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact224 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact225 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact224 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact226 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h367 : Countable ℕ := inferInstance
  let : Countable ℕ := h367
  (by
    let X := ℕ
    let h_countable := h367
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact227 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact228 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact227 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact229 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h371 : Nonempty (CofiniteTopology ℕ) := condition208
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact230 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact217 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact231 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact232 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ _ fact231 fact196 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact232 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact234 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact226 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact235 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact201 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact236 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact231 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact237 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact238 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact237 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact239 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h392 : Nonempty (CofiniteTopology ℕ) := condition208
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact240 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h395 : Nonempty (CofiniteTopology ℕ) := condition208
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic35 _ _ fact200 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact242 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h400 : Nonempty (CofiniteTopology ℕ) := condition208
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact243 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact244 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h407 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h406 : T2Space TopologyByExample.LongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact243 h407
    exact h406
theorem fact245 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact246 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact247 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact248 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact249 : ¬(AlexandrovDiscrete TopologyByExample.LongRay) :=
  propLogic2 _ _ _ fact245 fact248 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact250 : ¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact249 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact251 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact250 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact252 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact253 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact254 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact253 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact255 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact256 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic30 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact257 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact252 fact256 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact258 : ¬(TopologyByExample.BSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LongRay)))
theorem fact259 : ¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact258 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact260 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact259 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact261 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact262 : ¬(TopologyByExample.CSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ _ fact261 fact249 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact263 : ¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact262 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact264 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact263 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact265 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition266 : Nonempty TopologyByExample.Telophase := by
  have h443 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition267 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h445 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h445
theorem fact268 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h444 : Nonempty TopologyByExample.Telophase := condition266
  have _h446 : Nonempty TopologyByExample.HofmannLawsonSpace := condition267
  propLogic57 _ _ _ _ _ fact265 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact269 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic40 _ _ _ fact268 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact270 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact269 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact271 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact272 : ¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact257 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact273 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact272 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact274 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact275 : RegularSpace TopologyByExample.LongRay :=
  propLogic8 _ _ _ fact244 fact274 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact276 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic8 _ _ _ fact275 fact274 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact277 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact278 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact279 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact280 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
theorem fact281 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic26 _ _ _ fact279 fact280 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact282 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic38 _ _ _ fact277 fact281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact283 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic36 _ _ fact282 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact284 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact285 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact286 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact287 : ¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact286 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact288 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact287 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact289 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
theorem fact290 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h481 : Nonempty TopologyByExample.Telophase := condition266
  have _h482 : Nonempty TopologyByExample.HofmannLawsonSpace := condition267
  propLogic40 _ _ _ fact289 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact291 : ¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic40 _ _ _ fact290 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact292 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact291 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact293 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact294 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact295 : ¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact294 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact296 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact295 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact297 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact298 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact299 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact300 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
theorem fact301 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact302 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic26 _ _ _ fact299 fact301 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact303 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic38 _ _ _ fact297 fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact304 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic36 _ _ fact303 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact305 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
theorem fact306 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h505 : Nonempty TopologyByExample.Telophase := condition266
  have _h506 : Nonempty TopologyByExample.HofmannLawsonSpace := condition267
  propLogic58 _ _ _ fact305 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact307 : ¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic40 _ _ _ fact306 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact308 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact307 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact309 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact310 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact309 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact311 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact310 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact312 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay) :=
  propLogic9 _ _ _ fact261 fact249 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact313 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact312 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact314 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact313 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact315 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact316 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic41 _ _ _ fact315 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact317 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact316 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact318 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic34 _ _ _ fact280 fact305 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact319 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h533 : Nonempty TopologyByExample.Telophase := condition266
  have _h534 : Nonempty TopologyByExample.HofmannLawsonSpace := condition267
  propLogic40 _ _ _ fact318 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact320 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic40 _ _ _ fact319 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact321 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact320 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact322 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
theorem fact323 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h541 : Nonempty TopologyByExample.Telophase := condition266
  have _h542 : Nonempty TopologyByExample.HofmannLawsonSpace := condition267
  propLogic40 _ _ _ fact322 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact324 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic40 _ _ _ fact323 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact325 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact324 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact326 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact327 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact328 : T0Space TopologyByExample.Telophase :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact329 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
theorem fact330 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic26 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact331 : T0Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic38 _ _ _ fact326 fact330 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact332 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic36 _ _ fact331 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact333 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic33 _ _ _ fact329 fact289 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact334 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h561 : Nonempty TopologyByExample.Telophase := condition266
  have _h562 : Nonempty TopologyByExample.HofmannLawsonSpace := condition267
  propLogic59 _ _ _ _ _ fact333 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact335 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic40 _ _ _ fact334 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact336 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic35 _ _ fact335 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact337 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact338 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact337 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact339 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic80 _ _ _ fact338 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact340 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic35 _ _ fact339 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact341 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact342 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact343 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic67 _ _ _ fact342 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact344 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic35 _ _ fact343 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact345 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact346 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact347 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact348 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact347 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact349 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact350 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact349 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact351 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact348 fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact352 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic66 _ _ _ fact346 fact351 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact353 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic36 _ _ fact352 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact354 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact355 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact347 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact356 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact355 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact357 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact358 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic15 _ _ _ fact356 fact357 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact359 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact360 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact358 fact359 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact361 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic66 _ _ _ fact354 fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact362 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic36 _ _ fact361 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact363 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact364 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic15 _ _ _ fact363 fact348 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact365 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact364 fact349 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact366 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic66 _ _ _ fact345 fact365 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact367 : SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic36 _ _ fact366 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact368 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact369 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic33 _ _ _ fact368 fact342 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact370 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact371 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic67 _ _ _ fact370 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact372 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic35 _ _ fact371 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact373 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact374 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact373 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact375 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact376 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact374 fact375 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact377 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic66 _ _ _ fact368 fact376 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact378 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic36 _ _ fact377 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact379 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic67 _ _ _ fact369 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact380 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic35 _ _ fact379 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact381 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact382 : T2Space ℝ :=
  propLogic5 _ _ fact381 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact383 : T1Space ℝ :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact384 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact385 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact386 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition387 : Nonempty ℝ := by
  have h640 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h640
theorem fact388 : ¬(Subsingleton ℝ) :=
  have _h641 : Nonempty ℝ := condition387
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact389 : ¬(DiscreteTopology ℝ) :=
  propLogic68 _ _ _ fact385 fact388 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact390 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic2 _ _ _ fact383 fact389 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact391 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h645 : Nonempty ℝ := condition387
  have _h646 : Nonempty ℝ := condition387
  propLogic64 _ _ fact390 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact392 : TopologyByExample.KCSpace ℝ :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact393 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact394 : ¬(IndiscreteTopology ℝ) :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact395 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic30 _ _ _ fact385 fact394 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact396 : ¬(PrespectralSpace ℝ) :=
  propLogic7 _ _ _ fact392 fact395 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact397 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic1 _ _ fact396 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact398 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h659 : Nonempty ℝ := condition387
  have _h660 : Nonempty ℝ := condition387
  propLogic64 _ _ fact397 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact400 : BaireSpace ℝ :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact401 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact402 : LocallyCompactSpace ℝ :=
  propLogic15 _ _ _ fact385 fact401 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact403 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic5 _ _ fact392 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact404 : BaireSpace (ℝ × ℝ) :=
  have _h669 : Nonempty ℝ := condition387
  have _h670 : Nonempty ℝ := condition387
  propLogic62 _ _ _ _ _ fact400 fact402 fact403 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact405 : TopologyByExample.TDSpace ℝ :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact406 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic9 _ _ _ fact405 fact390 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact407 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h677 : Nonempty ℝ := condition387
  have _h678 : Nonempty ℝ := condition387
  propLogic64 _ _ fact406 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact408 : T2Space (ℝ × ℝ) :=
  propLogic63 _ _ fact382 fact382 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact409 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact410 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact411 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h687 : Nonempty ℝ := condition387
  have _h688 : Nonempty ℝ := condition387
  propLogic64 _ _ fact393 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact412 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h691 : Nonempty ℝ := condition387
  have _h692 : Nonempty ℝ := condition387
  propLogic64 _ _ fact396 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact413 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact414 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact413 fact413 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact415 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact416 : ¬(Countable ℝ) :=
  propLogic68 _ _ _ fact415 fact388 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact417 : ¬(Countable (ℝ × ℝ)) :=
  have _h701 : Nonempty ℝ := condition387
  have _h702 : Nonempty ℝ := condition387
  propLogic64 _ _ fact416 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact418 : TopologyByExample.DSpace ℝ :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact419 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact418 fact418 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact420 : ¬(Finite ℝ) :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact421 : ¬(Finite (ℝ × ℝ)) :=
  have _h711 : Nonempty ℝ := condition387
  have _h712 : Nonempty ℝ := condition387
  propLogic64 _ _ fact420 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact422 : SecondCountableTopology ℝ :=
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact423 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact422 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact424 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic63 _ _ fact423 fact423 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact425 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact402 fact402 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact426 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic4 _ _ fact393 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h725 : Nonempty ℝ := condition387
  have _h726 : Nonempty ℝ := condition387
  propLogic64 _ _ fact426 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact428 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic9 _ _ _ fact405 fact390 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact429 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h731 : Nonempty ℝ := condition387
  have _h732 : Nonempty ℝ := condition387
  propLogic81 _ _ _ fact428 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact430 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic63 _ _ fact422 fact422 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact431 : TopologyByExample.SoberSpace ℝ :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact432 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact431 fact431 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact433 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact405 fact405 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact434 : T0Space ℝ :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact435 : T0Space (ℝ × ℝ) :=
  propLogic63 _ _ fact434 fact434 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact436 : T1Space (ℝ × ℝ) :=
  propLogic63 _ _ fact383 fact383 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact437 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic5 _ _ fact432 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
theorem fact438 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h751 : Nonempty ℝ := condition387
  have _h752 : Nonempty ℝ := condition387
  propLogic64 _ _ fact395 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact439 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact440 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact441 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact355 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact442 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact443 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact347 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact444 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact445 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact446 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact447 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact448 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact446 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact449 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact450 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact451 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact452 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic15 _ _ _ fact356 fact357 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact453 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic25 _ _ _ fact374 fact347 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact454 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic82 _ _ _ _ fact363 fact450 fact451 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact455 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact456 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact452 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact457 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic30 _ _ _ fact448 fact451 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact458 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact459 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact458 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact460 : TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact459 fact127 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact461 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h789 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h790 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h789
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h789
    let h_countable_bounded := h790
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition462 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h792 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h793 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h792
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h793
  have h791 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h792
    let h_nonempty := h793
    exact (inferInstance))
  exact h791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition463 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h795 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h795
theorem fact464 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h794 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h796 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic44 _ _ _ _ _ _ _ fact461 fact132 fact147 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact465 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact459 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact466 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact465 fact128 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact467 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h803 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h804 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic45 _ _ _ _ _ fact129 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact468 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h808 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h808
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact469 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact468 fact130 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact470 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact459 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact471 : PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact470 fact131 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact472 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact458 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact473 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact474 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact473 fact133 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact475 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact476 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h824 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h824
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h824
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact477 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic83 _ _ _ _ fact475 fact458 fact476 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact478 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact477 fact134 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact479 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact480 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h828 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h829 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic39 _ _ _ fact479 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact481 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact476 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact482 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact481 fact137 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact483 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic33 _ _ _ fact475 fact479 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact484 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact483 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact485 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h840 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h841 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic49 _ _ _ fact484 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact486 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact472 fact132 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact487 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact488 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h846 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h847 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic48 _ _ _ _ _ fact487 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact489 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact476 fact140 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact490 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact483 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact491 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h854 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h855 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic39 _ _ _ fact490 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact492 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic25 _ _ _ fact475 fact458 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact493 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact492 fact143 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact494 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact475 fact142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact495 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact496 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h866 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h867 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic39 _ _ _ fact495 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact497 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact498 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h872 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h873 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic39 _ _ _ fact497 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact499 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h876 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h877 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic48 _ _ _ _ _ fact483 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact500 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact501 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact500 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact503 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact504 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ fact501 fact503 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact505 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact504 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact506 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact505 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact507 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h891 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition462
  have _h892 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition463
  propLogic39 _ _ _ fact506 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact508 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact509 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact510 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic32 _ _ _ fact508 fact509 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition511 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h898 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h899 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h898
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h899
  have h897 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h898
    let h_nonempty := h899
    exact (inferInstance))
  exact h897
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition512 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h901 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h901
theorem fact513 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h900 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h902 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic43 _ _ _ fact510 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact514 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact515 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact31 fact514 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact516 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact514 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact517 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact516 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact518 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact519 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic15 _ _ _ fact516 fact518 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact520 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact519 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact521 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have _h915 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h916 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic44 _ _ _ _ _ _ _ fact32 fact517 fact520 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact522 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact33 fact516 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact523 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact524 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact34 fact523 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact525 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
theorem fact526 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact527 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact36 fact526 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact528 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact514 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact529 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact37 fact528 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact530 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact517 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact531 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact46 fact530 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact532 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h937 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h938 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic39 _ _ _ fact47 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact533 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h941 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h942 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic39 _ _ _ fact48 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact534 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h945 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h946 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic39 _ _ _ fact50 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact535 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact536 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ _ fact535 fact516 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact537 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact538 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact51 fact537 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact539 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h955 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h956 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic49 _ _ _ fact54 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact540 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact45 fact517 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact541 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h961 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h962 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic48 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact542 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h965 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic17 _ _ fact42 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact543 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h968 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h969 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic39 _ _ _ fact55 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact544 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h972 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h973 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic43 _ _ _ fact509 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact545 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact52 fact508 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact546 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h978 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h979 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic39 _ _ _ fact57 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact547 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h982 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h983 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic39 _ _ _ fact58 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact548 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h986 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h987 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic48 _ _ _ _ _ fact53 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact549 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h990 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h991 : Nonempty TopologyByExample.NatTopScottSpace := condition512
  propLogic39 _ _ _ fact59 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact550 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact551 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic32 _ _ _ fact375 fact550 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition552 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h997 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h997
theorem fact553 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h996 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h998 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic43 _ _ _ fact551 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact554 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact555 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact556 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1003 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1004 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic43 _ _ _ fact555 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact557 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact558 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact559 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact558 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact560 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact561 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact560 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact562 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have _h1013 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1014 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic44 _ _ _ _ _ _ _ fact32 fact559 fact561 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact563 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1017 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1018 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic43 _ _ _ fact554 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact564 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic8 _ _ _ fact34 fact557 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact565 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic0 _ _ fact564 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact566 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact567 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic8 _ _ _ fact36 fact566 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact568 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic8 _ _ _ fact37 fact558 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact569 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact570 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic8 _ _ _ fact46 fact569 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact571 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1035 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1036 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic39 _ _ _ fact48 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact572 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic8 _ _ _ fact51 fact350 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact573 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic8 _ _ _ fact45 fact559 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact574 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1043 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1044 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic48 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact575 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1047 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1048 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic39 _ _ _ fact55 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact576 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1051 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1052 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic43 _ _ _ fact550 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact577 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic8 _ _ _ fact52 fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact578 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1057 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition511
  have _h1058 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition552
  propLogic48 _ _ _ _ _ fact53 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact579 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact580 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact581 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact580 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact582 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ _ fact579 fact581 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition583 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1066 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1066
theorem fact584 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1065 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1067 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact582 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact585 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact586 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact585 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact587 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1072 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1073 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact586 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact588 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1076 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1077 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic42 _ _ _ _ _ _ _ fact209 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact589 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1080 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1081 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact585 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact590 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact591 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1084 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1085 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic45 _ _ _ _ _ fact590 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact592 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact593 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact594 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact592 fact593 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact595 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact596 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact215 fact595 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact597 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact595 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact598 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact597 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact599 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact218 fact598 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact600 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact601 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1099 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1100 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact600 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact602 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact603 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact199 fact602 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact604 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic4 _ _ fact600 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact605 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1109 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1110 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact604 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact606 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact607 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact606 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact608 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact227 fact607 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact609 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact610 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1119 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1120 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic46 _ _ _ fact609 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact611 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact217 fact597 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact612 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact613 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1125 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1126 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact612 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact614 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact615 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1129 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1130 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic47 _ _ _ _ _ fact614 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact616 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact226 fact606 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact617 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1135 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1136 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic39 _ _ _ fact201 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact618 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact619 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact231 fact618 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact620 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact621 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact237 fact620 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact622 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact198 fact579 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact623 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic4 _ _ fact609 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact624 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1151 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1152 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact623 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact625 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1155 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1156 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic48 _ _ _ _ _ fact200 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact626 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1159 : Nonempty (CofiniteTopology ℕ) := condition208
  have _h1160 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact580 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact627 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1165 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1166 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1165
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1166
  (by
    let X := ℝ
    let h_continuum := h1165
    let h_uncountable := h1166
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact628 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact627 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition629 : Nonempty (CofiniteTopology ℝ) := by
  have h1169 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1170 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1169
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1170
  have h1171 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1169
    let h_uncountable := h1170
    exact (inferInstance))
  let : Infinite ℝ := h1171
  have h1168 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1169
    let h_uncountable := h1170
    let h_infinite := h1171
    exact (inferInstance))
  exact h1168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition630 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1173 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1173
theorem fact631 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1172 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1174 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact628 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact632 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact633 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact634 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact635 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact636 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic51 _ _ _ fact633 fact635 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact637 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact638 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1186 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1187 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact637 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact639 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact640 : ¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1190 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1191 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic84 _ _ _ _ _ _ _ fact639 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact641 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1194 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1195 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact636 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact642 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact643 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact644 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact642 fact643 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact645 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic0 _ _ fact644 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact646 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact647 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact648 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact646 fact647 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact649 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact642 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact650 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact651 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact649 fact650 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact652 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact649 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact653 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact652 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact654 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact655 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact654 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact656 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact655 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact657 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact653 fact656 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact658 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1225 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1226 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1225
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1226
  (by
    let X := ℝ
    let h_continuum := h1225
    let h_uncountable := h1226
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact659 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1228 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1229 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1228
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1229
  have h1230 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1228
    let h_uncountable := h1229
    exact (inferInstance))
  let : Infinite ℝ := h1230
  (by
    let X := ℝ
    let h_continuum := h1228
    let h_uncountable := h1229
    let h_infinite := h1230
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact660 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic65 _ _ _ _ fact632 fact658 fact659 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact661 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1232 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1233 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact660 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact662 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact663 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1236 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1237 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic43 _ _ _ fact662 («conditional_rule.product-d-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact664 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact665 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact664 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact666 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1244 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1245 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact665 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact667 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1248 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic17 _ _ fact627 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact668 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact669 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1253 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1254 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic49 _ _ _ fact668 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact670 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact652 fact655 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact671 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact672 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic9 _ _ _ fact671 fact628 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact673 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1263 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1264 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic48 _ _ _ _ _ fact672 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact674 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1267 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic17 _ _ fact664 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact675 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1270 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1271 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact635 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact676 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact677 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic25 _ _ _ fact676 fact654 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact678 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact671 fact677 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact679 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact680 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact679 fact676 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact681 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact682 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1282 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1283 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic43 _ _ _ fact681 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact683 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1287 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1288 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1287
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1288
  have h1289 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1287
    let h_uncountable := h1288
    exact (inferInstance))
  let : Infinite ℝ := h1289
  (by
    let X := ℝ
    let h_continuum := h1287
    let h_uncountable := h1288
    let h_infinite := h1289
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact684 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1290 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1291 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact683 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact685 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1294 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1295 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic48 _ _ _ _ _ fact634 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact686 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact683 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact687 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic34 _ _ _ fact679 fact686 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact688 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1302 : Nonempty (CofiniteTopology ℝ) := condition629
  have _h1303 : Nonempty TopologyByExample.NatUpperSpace := condition630
  propLogic39 _ _ _ fact687 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact689 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact690 : ¬(Subsingleton Bool) :=
  have h1312 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1312
  (by
    let X := Bool
    let h_nontrivial := h1312
    exact (not_subsingleton X))
theorem fact691 : ¬(PreconnectedSpace Bool) :=
  propLogic7 _ _ _ fact689 fact690 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact692 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact691 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact693 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic85 _ _ _ fact692 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact694 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic1 _ _ fact693 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition695 : Nonempty ℕ := by
  have h1318 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1318
  have h1317 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1318
    exact (inferInstance))
  exact h1317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition696 : Nonempty (ℕ → Bool) := by
  have h1320 : Nonempty (ℕ → Bool) := inferInstance
  exact h1320
theorem fact697 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have _h1319 : Nonempty ℕ := condition695
  have _h1321 : Nonempty (ℕ → Bool) := condition696
  propLogic43 _ _ _ fact694 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact698 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic5 _ _ fact689 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact699 : T2Space Bool :=
  propLogic5 _ _ fact698 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact700 : T1Space Bool :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact701 : T1Space (ℕ → Bool) :=
  propLogic36 _ _ fact700 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact702 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic0 _ _ fact701 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact703 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ fact702 fact694 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact704 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact703 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact705 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1338 : Nonempty ℕ := condition695
  have _h1339 : Nonempty (ℕ → Bool) := condition696
  propLogic43 _ _ _ fact704 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact706 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact707 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact706 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact708 : BaireSpace ℕ :=
  propLogic0 _ _ fact707 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact709 : RegularSpace Bool :=
  propLogic5 _ _ fact698 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact710 : RegularSpace (ℕ → Bool) :=
  propLogic36 _ _ fact709 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact711 : Finite Bool :=
  have h1355 : Finite Bool := inferInstance
  let : Finite Bool := h1355
  (by
    let X := Bool
    let h_finite := h1355
    exact (inferInstance))
theorem fact712 : CompactSpace Bool :=
  propLogic0 _ _ fact711 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact713 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic86 _ _ fact712 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact714 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact710 fact713 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact715 : T2Space (ℕ → Bool) :=
  propLogic36 _ _ fact699 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact716 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic0 _ _ fact715 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact717 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic5 _ _ fact716 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → Bool)))
theorem fact718 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have _h1365 : Nonempty ℕ := condition695
  have _h1366 : Nonempty (ℕ → Bool) := condition696
  propLogic44 _ _ _ _ _ _ _ fact708 fact714 fact717 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact719 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1369 : Nonempty ℕ := condition695
  have _h1370 : Nonempty (ℕ → Bool) := condition696
  propLogic43 _ _ _ fact703 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact720 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic5 _ _ fact706 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact721 : T2Space ℕ :=
  propLogic5 _ _ fact720 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact722 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact721 fact715 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact723 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic0 _ _ fact722 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
theorem fact724 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic0 _ _ fact723 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
theorem fact725 : ¬(Finite ℕ) :=
  have h1385 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1385
  (by
    let X := ℕ
    let h_infinite := h1385
    exact (Infinite.not_finite))
theorem fact726 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact706 fact725 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact727 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1387 : Nonempty ℕ := condition695
  have _h1388 : Nonempty (ℕ → Bool) := condition696
  propLogic39 _ _ _ fact726 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact728 : ZeroDimensionalSpace ℕ :=
  propLogic5 _ _ fact706 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact729 : LocallyConnectedSpace ℕ :=
  propLogic5 _ _ fact706 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact730 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact731 : LocallyCompactSpace ℕ :=
  propLogic25 _ _ _ fact729 fact730 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact732 : PrespectralSpace ℕ :=
  propLogic26 _ _ _ fact728 fact731 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact733 : ZeroDimensionalSpace Bool :=
  propLogic5 _ _ fact689 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact734 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic36 _ _ fact733 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact735 : PrespectralSpace (ℕ → Bool) :=
  propLogic26 _ _ _ fact734 fact714 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact736 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact732 fact735 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact737 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic0 _ _ fact731 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact738 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact714 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact739 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact737 fact738 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact740 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact741 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have _h1413 : Nonempty ℕ := condition695
  have _h1414 : Nonempty (ℕ → Bool) := condition696
  propLogic43 _ _ _ fact740 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact742 : SecondCountableTopology ℕ :=
  propLogic5 _ _ fact730 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact743 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact742 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact744 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact745 : SecondCountableTopology Bool :=
  propLogic5 _ _ fact744 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact746 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact745 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact747 : FirstCountableTopology (ℕ → Bool) :=
  propLogic36 _ _ fact746 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact748 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact743 fact747 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact749 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact731 fact714 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact750 : TopologyByExample.ScatteredSpace Bool :=
  propLogic5 _ _ fact689 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact751 : T0Space Bool :=
  propLogic5 _ _ fact750 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact752 : T0Space (ℕ → Bool) :=
  propLogic36 _ _ fact751 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact753 : SecondCountableTopology (ℕ → Bool) :=
  propLogic36 _ _ fact745 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic13 _ _ _ _ fact752 fact753 fact740 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact755 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1441 : Nonempty ℕ := condition695
  have _h1442 : Nonempty (ℕ → Bool) := condition696
  propLogic43 _ _ _ fact754 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact756 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic9 _ _ _ fact702 fact694 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact757 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have _h1447 : Nonempty ℕ := condition695
  have _h1448 : Nonempty (ℕ → Bool) := condition696
  propLogic47 _ _ _ _ _ fact756 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact758 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact742 fact753 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact759 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic5 _ _ fact706 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact760 : T0Space ℕ :=
  propLogic5 _ _ fact759 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact761 : AlexandrovDiscrete ℕ :=
  propLogic8 _ _ _ fact729 fact728 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact762 : TopologyByExample.TDSpace ℕ :=
  propLogic25 _ _ _ fact760 fact761 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact763 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact762 fact702 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact764 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact760 fact752 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact765 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact766 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact767 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact766 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition768 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h1467 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h1467
theorem fact769 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1468 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1469 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic54 _ _ _ _ _ _ _ fact765 fact597 fact767 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact770 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1472 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1473 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic55 _ _ _ _ _ fact590 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact771 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact772 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1476 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic41 _ _ _ fact771 («conditional_rule.product-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact773 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact774 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ fact773 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact775 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact774 fact607 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact776 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1484 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1485 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic58 _ _ _ fact609 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact777 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact778 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic15 _ _ _ fact777 fact774 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact779 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact778 fact606 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact780 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact781 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic33 _ _ _ fact780 fact771 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact782 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact781 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact783 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1496 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1497 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic41 _ _ _ fact782 («conditional_rule.product-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact784 : TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic25 _ _ _ fact780 fact773 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact785 : TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact784 fact618 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact786 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact780 fact620 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact787 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact788 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1506 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1507 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic41 _ _ _ fact787 («conditional_rule.product-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact789 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1510 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1511 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic40 _ _ _ fact623 («conditional_rule.product-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact790 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1514 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition768
  have _h1515 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic61 _ _ _ _ _ fact781 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition791 : Nonempty (OnePoint TopologyByExample.ArensFort) := by
  have h1518 : Nonempty (OnePoint TopologyByExample.ArensFort) := inferInstance
  exact h1518
theorem fact792 : ¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1519 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1520 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact582 («conditional_rule.product-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact793 : ¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1523 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1524 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact586 («conditional_rule.product-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact794 : BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1527 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1528 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic44 _ _ _ _ _ _ _ fact162 fact597 fact767 («conditional_rule.product-baire-transfers» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact795 : ¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1531 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1532 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact585 («conditional_rule.product-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact796 : ¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1535 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1536 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic45 _ _ _ _ _ fact590 («conditional_rule.product-coherent-transfers» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact797 : CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact165 fact593 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact798 : ¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1541 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1542 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic39 _ _ _ fact173 («conditional_rule.product-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact799 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1545 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1546 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic39 _ _ _ fact176 («conditional_rule.product-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact800 : ¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1549 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1550 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact600 («conditional_rule.product-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact801 : TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact178 fact602 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact802 : ¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1555 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1556 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact604 («conditional_rule.product-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact803 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1559 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic17 _ _ fact152 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact804 : ¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1562 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1563 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic46 _ _ _ fact609 («conditional_rule.product-kc-space-factors» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact805 : ¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1566 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1567 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic49 _ _ _ fact172 («conditional_rule.product-locally-compact-factors» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact806 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1570 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1571 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact612 («conditional_rule.product-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact807 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1574 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1575 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic47 _ _ _ _ _ fact614 («conditional_rule.product-scott-transfers» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact808 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1578 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic17 _ _ fact157 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact809 : TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact175 fact766 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact810 : TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact186 fact618 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact811 : T0Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact189 fact620 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact812 : T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact177 fact579 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact813 : ¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1589 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1590 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact623 («conditional_rule.product-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact814 : TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic5 _ _ fact809 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact815 : ¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1595 : Nonempty (OnePoint TopologyByExample.ArensFort) := condition791
  have _h1596 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic43 _ _ _ fact580 («conditional_rule.product-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact816 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact817 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact816 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition818 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1601 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition819 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h1603 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h1603
theorem fact820 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1602 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1604 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact817 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact821 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact822 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact821 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact823 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1609 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1610 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact822 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact824 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact825 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1613 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1614 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic60 _ _ _ _ _ _ _ fact824 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact826 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1617 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1618 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact821 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact827 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1621 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1622 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic57 _ _ _ _ _ fact337 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact828 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact829 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact441 fact828 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact830 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact828 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact831 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact830 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact832 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact444 fact831 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact833 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact834 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact363 fact833 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact835 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact836 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact835 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact837 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact357 fact836 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact838 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact839 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1639 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1640 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact838 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact840 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1643 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  propLogic17 _ _ fact816 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact841 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact842 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact843 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1648 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1649 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic58 _ _ _ fact842 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact844 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact443 fact830 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact845 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1654 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1655 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic41 _ _ _ fact449 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact846 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact847 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1658 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1659 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic59 _ _ _ _ _ fact846 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact848 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic4 _ _ fact816 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact849 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1664 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  propLogic17 _ _ fact848 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact850 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact851 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1669 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1670 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact850 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact852 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact835 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact853 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact453 fact852 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact854 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact835 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact855 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact374 fact854 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact856 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1681 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1682 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic41 _ _ _ fact454 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact857 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact858 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact857 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact859 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic4 _ _ fact824 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact860 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic82 _ _ _ _ fact858 fact833 fact859 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact861 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1691 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1692 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact860 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact862 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1695 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1696 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic59 _ _ _ _ _ fact841 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact863 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact864 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic34 _ _ _ fact854 fact863 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact865 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1703 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1704 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact864 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact866 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact867 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact868 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact867 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact869 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact870 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact869 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition871 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1714 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1714
theorem fact872 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h1713 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1715 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic44 _ _ _ _ _ _ _ fact439 fact868 fact870 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact873 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1718 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1719 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic56 _ _ _ _ _ fact337 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact874 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact441 fact867 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact875 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact868 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact876 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact444 fact875 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact877 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact878 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic8 _ _ _ fact877 fact870 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact879 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact357 fact878 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact880 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact881 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1732 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  propLogic17 _ _ fact880 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact882 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1735 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1736 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic49 _ _ _ fact447 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact883 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact443 fact868 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact884 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact452 fact869 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact885 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact886 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1743 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1744 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic43 _ _ _ fact885 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact887 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact374 fact877 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact888 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1749 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1750 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic39 _ _ _ fact454 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact889 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1753 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1754 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic39 _ _ _ fact455 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact890 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic5 _ _ fact884 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
theorem fact891 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1759 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h1760 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic39 _ _ _ fact457 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact892 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition893 : Nonempty TopologyByExample.RealScottSpace := by
  have h1763 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1763
theorem fact894 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1764 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1765 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic87 _ _ _ _ _ _ _ fact892 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact895 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1768 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1769 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic55 _ _ _ _ _ fact590 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact896 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact897 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic5 _ _ fact896 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact898 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact897 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact899 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact898 fact598 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact900 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1778 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1779 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic41 _ _ _ fact342 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact901 : FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact346 fact607 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact902 : ¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1784 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic58 _ _ _ fact609 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact903 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact897 fact597 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact904 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1790 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1791 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic41 _ _ _ fact370 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact905 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact906 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1794 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1795 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic41 _ _ _ fact905 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact907 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact368 fact620 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact908 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic4 _ _ fact342 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact909 : ¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1802 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1803 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic41 _ _ _ fact908 («conditional_rule.product-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact910 : ¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1806 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1807 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic40 _ _ _ fact623 («conditional_rule.product-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact911 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1810 : Nonempty TopologyByExample.RealScottSpace := condition893
  have _h1811 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition583
  propLogic61 _ _ _ _ _ fact369 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact912 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact913 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h1814 : Nonempty TopologyByExample.Telophase := condition266
  have _h1815 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic54 _ _ _ _ _ _ _ fact912 fact868 fact870 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact914 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1818 : Nonempty TopologyByExample.Telophase := condition266
  have _h1819 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic57 _ _ _ _ _ fact265 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact915 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact916 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1822 : Nonempty TopologyByExample.Telophase := condition266
  have _h1823 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic40 _ _ _ fact915 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact917 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact918 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact917 fact878 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact919 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact920 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic9 _ _ _ fact866 fact919 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact921 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1832 : Nonempty TopologyByExample.Telophase := condition266
  have _h1833 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic58 _ _ _ fact920 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact922 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact923 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact922 fact869 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact924 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1838 : Nonempty TopologyByExample.Telophase := condition266
  have _h1839 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic40 _ _ _ fact885 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact925 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact328 fact877 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact926 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic4 _ _ fact885 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact927 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1846 : Nonempty TopologyByExample.Telophase := condition266
  have _h1847 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic40 _ _ _ fact926 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact928 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact929 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1852 : Nonempty TopologyByExample.Telophase := condition266
  have _h1853 : Nonempty TopologyByExample.SpecRealSpace := condition871
  propLogic40 _ _ _ fact928 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact930 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic5 _ _ fact923 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition931 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1858 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1858
theorem fact932 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1859 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1860 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact817 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact933 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1863 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1864 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact822 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact934 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1867 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1868 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic60 _ _ _ _ _ _ _ fact824 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact935 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1871 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1872 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact821 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact936 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact937 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1875 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1876 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic57 _ _ _ _ _ fact936 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact938 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact939 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact938 fact858 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact940 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact941 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact940 fact828 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact942 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact940 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact943 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact942 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact944 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact943 fact831 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact945 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact946 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact947 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic26 _ _ _ fact945 fact946 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact948 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact947 fact833 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact949 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact950 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact949 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact951 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact950 fact836 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact952 : ¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1897 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1898 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact838 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact953 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1901 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  propLogic17 _ _ fact816 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact954 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1904 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1905 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic58 _ _ _ fact842 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact955 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact942 fact830 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact956 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic4 _ _ fact936 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact957 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1912 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1913 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic41 _ _ _ fact956 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact958 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1916 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1917 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic59 _ _ _ _ _ fact846 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact959 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1920 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  propLogic17 _ _ fact848 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact960 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1923 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1924 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact850 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact961 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact949 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact962 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact961 fact852 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact963 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact949 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact964 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact963 fact854 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact965 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic26 _ _ _ fact949 fact835 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact966 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1937 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1938 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact860 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact967 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1941 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1942 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic59 _ _ _ _ _ fact841 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact968 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1945 : Nonempty TopologyByExample.TwoLimitSequence := condition931
  have _h1946 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition819
  propLogic40 _ _ _ fact864 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact969 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic14 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact970 : Countable ℚ := inferInstance
theorem fact971 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact972 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact971 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact973 : SecondCountableTopology ℚ :=
  propLogic15 _ _ _ fact970 fact972 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact974 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact975 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact976 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ _ _ fact969 fact974 fact975 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact977 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact978 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact979 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact980 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact979 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact981 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
theorem fact982 : T2Space ℚ :=
  propLogic5 _ _ fact971 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact983 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic73 _ _ fact982 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact984 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact985 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact986 : RegularSpace ℚ :=
  propLogic5 _ _ fact971 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact987 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic19 _ _ _ fact982 fact986 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact988 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic5 _ _ fact987 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact989 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic8 _ _ _ fact969 fact988 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact990 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact991 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic0 _ _ fact974 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact992 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic22 _ _ fact971 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact993 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic24 _ _ _ fact992 fact976 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact994 : ¬(T1Space (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ _ fact993 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact995 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact996 : ¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact995 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact997 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact998 : ¬(T2Space (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ _ fact994 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact999 : ¬(TotallySeparatedSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic4 _ _ fact998 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1000 : ¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic34 _ _ _ fact969 fact999 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1001 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact1002 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1003 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1004 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact1002 fact1003 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1005 : TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact1001 fact1004 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1006 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact342 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1007 : ¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic40 _ _ _ fact1006 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1008 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1009 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact1008 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1010 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic27 _ _ _ fact1009 fact746 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1011 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact346 fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1012 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact1010 fact1011 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1013 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact1008 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1014 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact1013 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1015 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact1016 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic15 _ _ _ fact1014 fact1015 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1017 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic5 _ _ fact711 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact1018 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic27 _ _ _ fact1016 fact1017 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1019 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact354 fact359 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1020 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact1018 fact1019 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1021 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h2038 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2038
  have h2039 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2038
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h2039
  have h2040 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2038
    let h_nontrivial := h2039
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h2040
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2038
    let h_nontrivial := h2039
    let h_nonempty := h2040
    exact (inferInstance))
theorem fact1022 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact1021 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1023 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h2043 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2043
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2043
    exact (not_countable))
theorem fact1024 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact1022 fact1023 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1025 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic28 _ _ _ fact1024 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1026 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic41 _ _ _ fact1025 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1027 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact370 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1028 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic40 _ _ _ fact1027 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1029 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact1015 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1030 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic27 _ _ _ fact1029 fact751 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1031 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact368 fact375 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1032 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact1030 fact1031 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1033 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact369 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1034 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic40 _ _ _ fact1033 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1035 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1036 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1037 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact1038 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic16 _ _ _ _ fact1035 fact1036 fact1037 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1039 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic43 _ _ _ fact1038 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1040 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact1041 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1040 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1042 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1043 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1041 fact1042 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1044 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1041 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1045 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic5 _ _ fact1042 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1046 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1044 fact1045 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1047 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact1048 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1049 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1047 fact1048 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1050 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact1051 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1050 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1052 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1051 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1053 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic39 _ _ _ fact1052 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1054 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1041 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1055 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic5 _ _ fact1042 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1056 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1054 fact1055 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1057 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1040 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1058 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1057 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1059 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic5 _ _ fact1045 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1060 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact1059 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1061 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1058 fact1060 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1062 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic43 _ _ _ fact1037 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1063 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1064 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic39 _ _ _ fact1063 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1065 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1040 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1066 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact1036 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1067 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1065 fact1066 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1068 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1069 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1050 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1070 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1069 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1071 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic30 _ _ _ fact1068 fact1070 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1072 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic68 _ _ _ fact1054 fact1071 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1073 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic39 _ _ _ fact1072 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1074 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1057 fact1059 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1076 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic39 _ _ _ fact1075 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1077 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1078 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic15 _ _ _ fact1077 fact1065 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1079 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1078 fact1036 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1080 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact1081 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic43 _ _ _ fact1080 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1082 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact1083 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1082 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1084 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic37 _ _ _ fact1083 fact1035 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1085 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1086 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1085 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1087 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic30 _ _ _ fact1068 fact1086 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1088 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic50 _ _ _ fact1082 fact1087 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1089 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic39 _ _ _ fact1088 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1090 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1091 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic15 _ _ _ fact1068 fact1077 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1092 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic51 _ _ _ fact1091 fact1069 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1093 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic33 _ _ _ fact1090 fact1092 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1094 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic39 _ _ _ fact1093 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1095 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic39 _ _ _ fact1071 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1096 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1082 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1097 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1098 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic5 _ _ fact1097 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1099 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1100 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic15 _ _ _ fact1097 fact1099 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1101 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic5 _ _ fact1100 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1102 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic8 _ _ _ fact1098 fact1101 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1103 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1096 fact1102 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1104 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1105 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1047 fact1104 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1106 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1107 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1106 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1108 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1065 fact1107 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1109 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1110 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic15 _ _ _ fact1044 fact1109 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1111 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic15 _ _ _ fact1097 fact1099 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1112 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1110 fact1111 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1113 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1078 fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1114 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1115 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic37 _ _ _ fact1083 fact1114 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1116 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic39 _ _ _ fact510 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1117 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact654 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1118 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact514 fact1117 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1119 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact639 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1120 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact1117 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1121 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact516 fact1120 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1122 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1123 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1124 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact1122 fact1123 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1125 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact526 fact647 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1126 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact528 fact650 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1127 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact530 fact656 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1128 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact1129 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact535 fact1128 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1130 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact662 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1131 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact654 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1132 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact537 fact1131 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1133 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1134 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic9 _ _ _ fact523 fact1133 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1135 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic39 _ _ _ fact1134 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1136 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact517 fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1137 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic15 _ _ _ fact516 fact518 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1138 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1139 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact1137 fact1138 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1140 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic15 _ _ _ fact1128 fact1131 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1141 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact536 fact1140 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1142 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic33 _ _ _ fact676 fact662 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1143 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact1142 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1144 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact1143 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1145 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic39 _ _ _ fact509 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1146 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic37 _ _ _ fact508 fact676 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1147 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic4 _ _ fact509 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1148 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic39 _ _ _ fact1147 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1149 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic4 _ _ fact1147 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1150 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic39 _ _ _ fact1149 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1151 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact1142 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1152 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic4 _ _ fact1149 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1153 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic34 _ _ _ fact508 fact1152 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1154 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic39 _ _ _ fact1153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1155 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact551 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1156 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact555 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1157 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact639 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1158 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1159 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact1123 fact1003 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1160 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact647 fact566 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1161 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact650 fact558 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1162 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact656 fact569 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1163 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact662 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1164 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact1131 fact350 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1165 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact1166 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic9 _ _ _ fact643 fact1165 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1167 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1166 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1168 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact655 fact559 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1169 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact1138 fact359 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1170 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact1140 fact349 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1171 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1143 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1172 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1173 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact676 fact375 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1174 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact681 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1175 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1176 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1175 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1142 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1178 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic4 _ _ fact1175 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1179 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic34 _ _ _ fact676 fact1178 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1180 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1179 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1181 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1182 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic16 _ _ _ _ fact368 fact345 fact1181 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1183 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1182 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1184 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1185 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1184 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1186 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1185 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1187 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact892 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1188 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1189 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1190 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1189 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1191 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact1184 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1192 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact898 fact569 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1193 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact897 fact559 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1194 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic37 _ _ _ fact345 fact349 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1195 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact905 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1196 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1197 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1196 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1198 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1197 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1199 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1200 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic38 _ _ _ fact1198 fact1199 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1201 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2342 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2342
theorem fact1202 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2341 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h2343 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1201
  propLogic44 _ _ _ _ _ _ _ fact439 fact1098 fact1101 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1203 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic38 _ _ _ fact765 fact1202 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1204 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic38 _ _ _ fact1200 fact1203 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1205 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2350 : Nonempty TopologyByExample.PosetTwoZeros := condition818
  have _h2351 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1201
  propLogic56 _ _ _ _ _ fact337 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1206 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic40 _ _ _ fact1205 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1207 : ¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic40 _ _ _ fact1206 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1208 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic41 _ _ _ fact771 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1209 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic40 _ _ _ fact1208 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1210 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1196 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1211 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1210 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1212 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic38 _ _ _ fact1211 fact350 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1213 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact348 fact1107 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1214 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic38 _ _ _ fact774 fact1213 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1215 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic38 _ _ _ fact1212 fact1214 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1216 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1196 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1217 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1196 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact1218 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic8 _ _ _ fact1216 fact1217 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact1219 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1218 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1220 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1219 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1221 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1210 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact1222 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact1223 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact1222 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1224 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic15 _ _ _ fact1220 fact1223 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact1225 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic38 _ _ _ fact1224 fact359 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1226 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1227 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact356 fact1097 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1228 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact357 fact1099 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1229 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic15 _ _ _ fact1227 fact1228 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1230 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic38 _ _ _ fact1226 fact1229 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1231 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic38 _ _ _ fact1225 fact1230 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1232 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1196 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact1233 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h2407 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2407
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2407
    exact (not_countable))
theorem fact1234 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact1232 fact1233 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1235 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1234 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1236 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic41 _ _ _ fact1235 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1237 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic41 _ _ _ fact782 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1238 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic40 _ _ _ fact1237 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1239 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1232 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1240 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic38 _ _ _ fact1239 fact375 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1241 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact374 fact1114 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1242 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic38 _ _ _ fact780 fact1241 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1243 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic38 _ _ _ fact1240 fact1242 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1244 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic41 _ _ _ fact781 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic40 _ _ _ fact1244 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1246 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact1247 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact1246 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1248 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic1 _ _ fact1247 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact1249 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact1250 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact1251 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic9 _ _ _ fact1250 fact1248 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1252 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact1253 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact1254 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact1253 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact1255 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact1256 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic50 _ _ _ fact1254 fact1255 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact1257 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic4 _ _ fact265 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1258 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic4 _ _ fact265 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1259 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic9 _ _ _ fact1250 fact1248 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1260 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic24 _ _ _ fact1253 fact1249 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact1261 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic5 _ _ fact922 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1262 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic24 _ _ _ fact278 fact1246 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1263 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact1264 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic16 _ _ _ _ fact1114 fact1106 fact1263 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1265 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact1266 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1265 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1267 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1268 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1098 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1269 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact1270 : ¬(T1Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic4 _ _ fact1269 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1271 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic4 _ _ fact1270 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1272 : ¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1271 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
theorem fact1274 : ¬(T2Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic4 _ _ fact1270 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1275 : ¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic24 _ _ _ fact1098 fact1265 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
