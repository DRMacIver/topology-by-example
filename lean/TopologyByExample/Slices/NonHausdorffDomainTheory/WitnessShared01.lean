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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.KTopology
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
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact5 : ¬(TopologyByExample.CSpace TopologyByExample.ArensSpace) :=
  propLogic4 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact6 : ¬(TopologyByExample.BSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ArensSpace)))
theorem fact7 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact8 : BaireSpace TopologyByExample.ArensSpace :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensSpace)))
theorem fact9 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact10 : T0Space TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact11 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic33 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem fact12 : T2Space TopologyByExample.ArensSpace :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem fact13 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
theorem fact14 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem fact15 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact16 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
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
  have h24 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic13 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact16 fact1 h27
  exact h24
theorem fact18 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic84 _ _ _ _ fact12 fact3 fact17 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact19 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic85 _ _ _ _ fact3 fact12 fact4 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact20 : ¬(PrespectralSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact21 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace :=
  propLogic37 _ _ _ fact7 fact10 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.ArensSpace)))
theorem fact22 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) :=
  propLogic34 _ _ _ fact21 fact19 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact23 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.ArensSpace)))
theorem fact24 : TopologyByExample.DSpace TopologyByExample.ArensSpace :=
  propLogic18 _ _ _ fact10 fact23 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.ArensSpace)))
theorem fact25 : ¬(Finite TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact26 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact27 : T1Space TopologyByExample.ArensSpace :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact28 : TopologyByExample.TDSpace TopologyByExample.ArensSpace :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ArensSpace)))
theorem fact29 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace) :=
  propLogic36 _ _ _ fact28 fact2 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ArensSpace)))
theorem fact30 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact31 : ¬(Subsingleton Bool) :=
  have h57 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h57
  (by
    let X := Bool
    let h_nontrivial := h57
    exact (not_subsingleton X))
theorem fact32 : ¬(PreconnectedSpace Bool) :=
  propLogic4 _ _ _ fact30 fact31 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact33 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact34 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic86 _ _ _ fact33 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact35 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact36 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact37 : T2Space Bool :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact38 : T1Space Bool :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact39 : T1Space (ℕ → Bool) :=
  propLogic20 _ _ fact38 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact40 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact41 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic36 _ _ _ fact40 fact35 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact42 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact43 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic7 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic20 _ _ fact43 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact45 : BaireSpace (ℕ → Bool) :=
  propLogic7 _ _ fact44 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact46 : T2Space (ℕ → Bool) :=
  propLogic20 _ _ fact37 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact47 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact48 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
theorem fact49 : Finite Bool :=
  have h91 : Finite Bool := inferInstance
  let : Finite Bool := h91
  (by
    let X := Bool
    let h_finite := h91
    exact (inferInstance))
theorem fact50 : CompactSpace Bool :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact51 : CompactSpace (ℕ → Bool) :=
  propLogic20 _ _ fact50 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact52 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact53 : PrespectralSpace Bool :=
  propLogic7 _ _ fact52 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact54 : PrespectralSpace (ℕ → Bool) :=
  propLogic87 _ _ _ fact53 fact50 («conditional_rule.countable-power-compact-open-basis» (X := (Bool)))
theorem fact55 : AlexandrovDiscrete Bool :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact56 : LocallyCompactSpace Bool :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact57 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic7 _ _ fact56 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact58 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic87 _ _ _ fact57 fact50 («conditional_rule.countable-power-core-compact» (X := (Bool)))
theorem fact59 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact60 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
theorem fact61 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact62 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact63 : SecondCountableTopology Bool :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact64 : FirstCountableTopology Bool :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact65 : FirstCountableTopology (ℕ → Bool) :=
  propLogic20 _ _ fact64 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact66 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic87 _ _ _ fact56 fact50 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact67 : TopologyByExample.ScatteredSpace Bool :=
  propLogic6 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact68 : T0Space Bool :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact69 : T0Space (ℕ → Bool) :=
  propLogic20 _ _ fact68 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact70 : SecondCountableTopology (ℕ → Bool) :=
  propLogic20 _ _ fact63 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact71 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic88 _ _ _ _ fact69 fact70 fact59 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact72 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic36 _ _ _ fact40 fact35 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact73 : TopologyByExample.SoberSpace Bool :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact74 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic20 _ _ fact73 («conditional_rule.countable-power-sober» (X := (Bool)))
theorem fact75 : TopologyByExample.KCSpace Bool :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact76 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact77 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic20 _ _ fact76 («conditional_rule.countable-power-well-filtered» (X := (Bool)))
theorem fact78 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact79 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact80 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic24 _ _ fact79 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact81 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact82 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact83 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact84 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact85 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact84 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact86 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact87 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact83 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact88 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact89 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic2 _ _ fact88 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact90 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact91 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact90 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact92 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact93 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact94 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact95 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact94 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact96 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact92 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact97 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact98 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact97 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact99 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition100 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h175 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h175
theorem fact101 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h176 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition100
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact102 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact93 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact103 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact104 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact103 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact105 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact106 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact107 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic89 _ _ _ fact105 fact106 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact108 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact82 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact109 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact110 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact111 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact110 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact112 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact113 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact112 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact114 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact115 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic2 _ _ fact114 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact116 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h197 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition100
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact117 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h200 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition100
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact118 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact109 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact119 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h205 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition100
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact120 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic5 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact121 : Countable ℚ := inferInstance
theorem fact122 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact123 : FirstCountableTopology ℚ :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact124 : SecondCountableTopology ℚ :=
  propLogic45 _ _ _ fact121 fact123 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact125 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic7 _ _ fact124 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact126 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact127 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic77 _ _ _ _ fact120 fact125 fact126 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact128 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact127 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact129 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic24 _ _ fact128 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition130 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := by
  have h223 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
  exact h223
theorem fact131 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h224 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition130
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact132 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic24 _ _ fact131 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact134 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact135 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact136 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact137 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact136 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact138 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact137 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact139 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact140 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact135 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact141 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact140 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact142 : T2Space ℚ :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact143 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic47 _ _ fact142 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact144 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact143 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact145 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact144 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact146 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact147 : CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact146 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact148 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact149 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact148 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact150 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact149 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact151 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact152 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact153 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact133 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact154 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact153 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact155 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact126 («conditional_rule.open-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact156 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact155 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact157 : RegularSpace ℚ :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact158 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic78 _ _ _ fact142 fact157 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact159 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact160 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic18 _ _ _ fact120 fact159 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact161 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact160 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact162 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact161 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact163 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact164 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact165 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact164 («conditional_rule.open-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact166 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact165 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact167 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact168 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact167 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact169 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact168 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact170 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact170 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact171 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact173 : ¬(IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact174 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic79 _ _ fact122 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact175 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic40 _ _ _ fact174 fact127 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact176 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact175 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact177 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact176 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact178 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic3 _ _ fact177 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact179 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact180 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact181 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact134 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact182 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic12 _ _ fact181 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact183 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact174 («conditional_rule.open-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact184 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic89 _ _ _ fact183 fact161 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact185 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact158 («conditional_rule.open-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact186 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact185 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact187 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact120 («conditional_rule.open-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact188 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact187 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact189 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic40 _ _ _ fact151 fact132 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact190 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact159 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact191 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact190 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact192 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic32 _ _ _ fact152 fact173 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact193 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact194 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition195 : Nonempty TopologyByExample.Telophase := by
  have h347 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition196 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h349 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h349
theorem fact197 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h348 : Nonempty TopologyByExample.Telophase := condition195
  have _h350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact194 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact198 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic16 _ _ fact197 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact199 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact200 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact199 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact201 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h357 : Nonempty TopologyByExample.Telophase := condition195
  have _h358 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact200 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact202 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact201 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact203 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact204 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h365 : Nonempty TopologyByExample.Telophase := condition195
  have _h366 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact199 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact205 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact204 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact206 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact207 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h371 : Nonempty TopologyByExample.Telophase := condition195
  have _h372 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic29 _ _ _ _ _ fact206 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact208 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact207 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact209 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact210 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact211 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact212 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact209 fact211 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact213 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact212 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact214 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact215 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h383 : Nonempty TopologyByExample.Telophase := condition195
  have _h384 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact214 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact216 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact215 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact217 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact218 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact219 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact220 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact221 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact222 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact218 fact221 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact223 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact222 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact224 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact225 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact226 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact227 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic42 _ _ _ fact225 fact226 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact228 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h403 : Nonempty TopologyByExample.Telophase := condition195
  have _h404 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact227 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact229 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact228 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact230 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact231 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact232 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact233 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact234 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact231 fact233 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact235 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact234 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact236 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact237 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h417 : Nonempty TopologyByExample.Telophase := condition195
  have _h418 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact236 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact238 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact237 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact239 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h423 : Nonempty TopologyByExample.Telophase := condition195
  propLogic24 _ _ fact193 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact240 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact239 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition241 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := by
  have h428 : Nonempty TopologyByExample.Telophase := condition195
  let : Nonempty TopologyByExample.Telophase := h428
  have h429 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h429
  have h427 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := inferInstance
  exact h427
theorem fact242 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h430 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition241
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact243 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact244 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h436 : Nonempty TopologyByExample.Telophase := condition195
  have _h437 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact243 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact245 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact244 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact246 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact247 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h442 : Nonempty TopologyByExample.Telophase := condition195
  have _h443 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic73 _ _ _ _ _ fact246 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact248 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic26 _ _ _ fact247 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact249 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact250 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h450 : Nonempty TopologyByExample.Telophase := condition195
  propLogic24 _ _ fact249 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact251 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact250 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact252 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact253 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact254 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h457 : Nonempty TopologyByExample.Telophase := condition195
  have _h458 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact253 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact255 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact254 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact256 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact257 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact258 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact256 fact257 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact259 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact258 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact260 : T0Space TopologyByExample.Telophase :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact261 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact262 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact260 fact261 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact263 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact262 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact264 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h478 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition241
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact265 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h481 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition241
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact266 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h485 : Nonempty TopologyByExample.Telophase := condition195
  have _h486 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic73 _ _ _ _ _ fact252 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact266 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact268 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h490 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition241
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact269 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact270 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact271 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic34 _ _ _ fact269 fact270 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact272 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic90 _ _ _ fact271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact273 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic16 _ _ fact272 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition274 : Nonempty TopologyByExample.NatUpperSpace := by
  have h503 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h503
theorem fact275 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h502 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h504 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic14 _ _ _ fact200 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact276 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact275 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact277 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact276 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact278 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact277 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact279 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact280 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h515 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h516 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic14 _ _ _ fact199 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact281 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact280 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact282 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact283 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact282 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact284 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact285 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact286 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact287 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact288 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact210 fact287 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact289 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic7 _ _ fact288 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact290 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic82 _ _ _ fact286 fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact291 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic82 _ _ _ fact285 fact290 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact292 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact291 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact293 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact294 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact293 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact295 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact296 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic90 _ _ _ fact295 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact297 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact296 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact298 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact297 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact299 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact300 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact301 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact302 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact303 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact304 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact305 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic7 _ _ fact304 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact306 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact307 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact306 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact308 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic7 _ _ fact307 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact309 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact221 fact308 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact310 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic82 _ _ _ fact305 fact309 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact311 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic82 _ _ _ fact302 fact310 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact312 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact311 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact313 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact314 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact315 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact316 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact317 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact315 fact316 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact318 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic82 _ _ _ fact314 fact317 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact319 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic82 _ _ _ fact313 fact318 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact320 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact319 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact321 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact322 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h577 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h578 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic28 _ _ _ fact321 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact323 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact322 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact324 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact323 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact325 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact324 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact326 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact327 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic90 _ _ _ fact326 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact328 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact327 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact329 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h591 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic24 _ _ fact193 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact330 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact329 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact331 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact330 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact332 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact331 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition333 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h598 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition334 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h599 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  let : Nonempty TopologyByExample.NatTopScottSpace := h599
  have h597 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h597
theorem fact335 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h600 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition334
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact336 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact220 fact307 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact337 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic82 _ _ _ fact304 fact336 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact338 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic82 _ _ _ fact301 fact337 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact339 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact338 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact340 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact341 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic90 _ _ _ fact340 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact342 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact341 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact343 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact342 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact344 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h622 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h623 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic31 _ _ _ _ _ fact246 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact345 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact344 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact346 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact345 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic26 _ _ _ fact346 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact348 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h632 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic24 _ _ fact249 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact349 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact348 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact350 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact349 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact351 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact350 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact352 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h641 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h642 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic14 _ _ _ fact253 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact353 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact352 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact354 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact353 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact355 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact354 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact356 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic90 _ _ _ fact270 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact357 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact356 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact358 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact359 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact360 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact361 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact261 fact360 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact362 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic82 _ _ _ fact359 fact361 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact363 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic82 _ _ _ fact269 fact362 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact364 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact363 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact365 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h662 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition334
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact366 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h665 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition334
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact367 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h671 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h672 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic31 _ _ _ _ _ fact252 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact368 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic81 _ _ _ fact367 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact369 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic81 _ _ _ fact368 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact370 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic17 _ _ fact369 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact371 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h678 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition334
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition372 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h684 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h684
  have h685 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h684
    exact (inferInstance))
  let : Nonempty Bool := h685
  have h683 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h684
    let h_nonempty := h685
    exact (inferInstance))
  exact h683
theorem fact373 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h686 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h687 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact194 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact374 : ¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact373 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact375 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic16 _ _ fact374 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact376 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h694 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h695 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact200 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact377 : ¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact376 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact378 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact377 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact379 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact380 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h704 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h705 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact199 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact381 : ¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact380 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact382 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact381 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact383 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact384 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h712 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h713 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic29 _ _ _ _ _ fact383 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact385 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact384 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact386 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact385 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact387 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h723 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h723
  have h724 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h723
    exact (inferInstance))
  let : Nonempty Bool := h724
  (by
    let I := Bool
    let h_nontrivial := h723
    let h_nonempty := h724
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact388 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact389 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact388 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact390 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h727 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h728 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact389 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact391 : ¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact390 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact392 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact391 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact393 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact394 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h735 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h736 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact393 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact395 : ¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact394 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact396 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact395 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact397 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact398 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic7 _ _ fact397 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact399 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact398 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact400 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic7 _ _ fact399 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact401 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact402 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic7 _ _ fact401 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact403 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact402 fact221 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact404 : TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic82 _ _ _ fact400 fact403 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact405 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact404 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact406 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact407 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact408 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact409 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic42 _ _ _ fact407 fact408 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact410 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h765 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h766 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact409 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact411 : ¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact410 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact412 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact411 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact413 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact414 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact415 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact414 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact416 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic18 _ _ _ fact413 fact415 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact417 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact418 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact419 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact418 fact233 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact420 : TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic82 _ _ _ fact416 fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact421 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact420 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact422 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h786 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h787 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact236 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact423 : ¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact422 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact424 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact423 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact425 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h794 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  propLogic24 _ _ fact193 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact426 : ¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact425 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact427 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact426 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition428 : Nonempty TopologyByExample.SpecRealSpace := by
  have h800 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition429 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := by
  have h801 : Nonempty TopologyByExample.SpecRealSpace := condition428
  let : Nonempty TopologyByExample.SpecRealSpace := h801
  have h799 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := inferInstance
  exact h799
theorem fact430 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h802 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition429
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact432 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h809 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h810 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact431 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact433 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact432 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact434 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact433 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact435 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h817 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h818 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic73 _ _ _ _ _ fact246 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact436 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact435 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic26 _ _ _ fact436 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact438 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h825 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  propLogic24 _ _ fact249 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact439 : ¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact438 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact440 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact439 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact441 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h832 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h833 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact253 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact442 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact441 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact443 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact442 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact444 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact445 : ¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic90 _ _ _ fact444 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact446 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact445 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact447 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact448 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact447 fact261 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact449 : T0Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic82 _ _ _ fact413 fact448 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact450 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact449 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact451 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h850 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition429
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact452 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h853 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition429
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact453 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h858 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h859 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic73 _ _ _ _ _ fact252 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact454 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic81 _ _ _ fact453 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact455 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic17 _ _ fact454 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact456 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h864 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition429
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact457 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h869 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h869
  (by
    let X := ℕ
    let h_infinite := h869
    exact (inferInstance))
theorem fact458 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h871 : Countable ℕ := inferInstance
  let : Countable ℕ := h871
  have h872 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h872
  (by
    let X := ℕ
    let h_countable := h871
    let h_infinite := h872
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact459 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact457 fact458 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact460 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact461 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact462 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact463 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact464 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact465 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact462 fact464 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact466 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact467 : Countable (CofiniteTopology ℕ) :=
  have h887 : Countable ℕ := inferInstance
  let : Countable ℕ := h887
  (by
    let X := ℕ
    let h_countable := h887
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact468 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h889 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h889
  (by
    let X := ℕ
    let h_infinite := h889
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact469 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic56 _ _ _ _ fact467 fact461 fact468 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition470 : Nonempty (CofiniteTopology ℕ) := by
  have h892 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h892
  have h891 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h892
    exact (inferInstance))
  exact h891
theorem fact471 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h893 : Nonempty (CofiniteTopology ℕ) := condition470
  propLogic1 _ _ fact469 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact472 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact473 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact472 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact474 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact475 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact472 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact476 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h904 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h904
  (by
    let X := ℕ
    let h_infinite := h904
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact477 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact476 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact478 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact479 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact477 fact478 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact480 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact481 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact482 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact481 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact483 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact484 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact485 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact483 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact486 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact487 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact488 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h922 : Countable ℕ := inferInstance
  let : Countable ℕ := h922
  (by
    let X := ℕ
    let h_countable := h922
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact489 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact488 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact490 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact491 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic36 _ _ _ fact491 fact460 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact493 : T0Space (CofiniteTopology ℕ) :=
  propLogic7 _ _ fact461 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact494 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h933 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h933
  (by
    let X := ℕ
    let h_infinite := h933
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact495 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic32 _ _ _ fact457 fact485 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact496 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h937 : Nonempty (CofiniteTopology ℕ) := condition470
  propLogic64 _ _ _ _ _ _ fact474 fact488 fact461 fact468 fact483 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact497 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact498 : ¬(FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic91 _ _ _ _ fact497 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact499 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic1 _ _ fact498 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact500 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact501 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact502 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact501 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact503 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact502 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact504 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact505 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact506 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact507 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact508 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic92 _ _ fact507 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact509 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CountableCoreExample.Point)) :=
  propLogic56 _ _ _ _ fact505 fact506 fact508 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.CountableCoreExample.Point)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition510 : Nonempty TopologyByExample.CountableCoreExample.Point := by
  have h957 : Nonempty TopologyByExample.CountableCoreExample.Point := inferInstance
  exact h957
theorem fact511 : ¬(BaireSpace TopologyByExample.CountableCoreExample.Point) :=
  have _h958 : Nonempty TopologyByExample.CountableCoreExample.Point := condition510
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact512 : ¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact511 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact513 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact501 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact514 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic1 _ _ fact513 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact515 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact516 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic24 _ _ fact515 («conditional_rule.cofinite-point-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact517 : CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic5 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact518 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact519 : TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact518 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact520 : Countable (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact505 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact521 : T1Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact506 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact522 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic7 _ _ fact521 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact523 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact524 : ¬(Finite TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact525 : ¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact524 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact526 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact528 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic93 _ _ _ _ fact520 fact519 fact513 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact529 : ¬(SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic3 _ _ fact498 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact530 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic13 _ _ _ fact519 fact513 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact531 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic7 _ _ fact521 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact532 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic7 _ _ fact506 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact533 : T0Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact532 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact534 : ¬(DiscreteTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact535 : ¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic94 _ _ fact534 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact536 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact537 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic13 _ _ _ fact519 fact513 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact538 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
  propLogic13 _ _ _ fact533 fact536 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))
theorem fact539 : ¬(CompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact500 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact540 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact515 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact541 : ¬(T2Space TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact542 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact543 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact544 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact545 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact543 fact544 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact546 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact545 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact547 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact548 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact547 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact549 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact546 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact550 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact551 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact550 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact552 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact551 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact553 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact552 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact554 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1040 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1040
  have h1041 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1040
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1041
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1040
    let h_infinite := h1041
    exact (Infinite.not_finite))
theorem fact555 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ _ fact542 fact554 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact556 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact546 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact557 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact550 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact558 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact559 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact557 fact558 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact560 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact559 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact561 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1054 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1054
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1054
    exact (not_countable))
theorem fact562 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact551 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact563 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact562 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact564 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact550 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact565 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact566 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact567 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic45 _ _ _ fact549 fact563 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact568 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic40 _ _ _ fact566 fact561 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact569 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact551 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact570 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact566 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact571 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic33 _ _ _ fact570 fact545 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact572 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact552 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact573 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact574 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1079 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1079
  have h1080 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1079
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1080
  have h1081 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1079
    let h_nontrivial := h1080
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1081
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1079
    let h_nontrivial := h1080
    let h_nonempty := h1081
    exact (inferInstance))
theorem fact575 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact576 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact574 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact577 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact576 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact578 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact575 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact579 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact580 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact575 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact581 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact582 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact581 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact584 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact583 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact585 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact582 fact584 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact586 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact587 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact586 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact588 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1105 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1105
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1105
    exact (not_countable))
theorem fact589 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact590 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic95 _ _ fact574 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact591 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact592 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ fact573 fact590 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact593 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact592 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact594 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact593 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact595 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic45 _ _ _ fact578 fact589 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact596 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic40 _ _ _ fact576 fact588 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact597 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact598 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic37 _ _ _ fact576 fact597 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact599 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact597 fact573 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact600 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic96 _ _ _ _ _ fact579 fact576 fact591 fact588 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact601 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact598 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact602 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact585 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact603 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact604 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact603 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact605 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact606 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact604 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact607 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact608 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic7 _ _ fact607 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact609 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic7 _ _ fact607 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact610 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic7 _ _ fact607 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact611 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact603 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact612 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic7 _ _ fact611 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact613 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact614 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact615 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact616 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact603 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact617 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic36 _ _ _ fact607 fact615 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact618 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact619 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic45 _ _ _ fact613 fact616 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact620 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact621 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic27 _ _ _ fact620 fact614 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact622 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact621 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact623 : TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic33 _ _ _ fact620 fact603 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact624 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact625 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact624 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact626 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact625 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact627 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic13 _ _ _ fact620 fact626 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact628 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
theorem fact629 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact628 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact630 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
theorem fact631 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact629 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact632 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
theorem fact633 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic7 _ _ fact632 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact634 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic7 _ _ fact632 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact635 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact628 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact636 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic7 _ _ fact635 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact637 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
theorem fact638 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
theorem fact639 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
theorem fact640 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact628 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact641 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic36 _ _ _ fact632 fact639 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact642 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
theorem fact643 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
theorem fact644 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic97 _ _ _ _ fact643 fact632 fact637 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact645 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic27 _ _ _ fact643 fact638 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact646 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact647 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
theorem fact648 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact647 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact649 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact648 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact650 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic13 _ _ _ fact643 fact649 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact651 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact652 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic6 _ _ fact651 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact653 : T2Space ℕ :=
  propLogic6 _ _ fact652 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact654 : TopologyByExample.KCSpace ℕ :=
  propLogic7 _ _ fact653 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact655 : LocallyConnectedSpace ℕ :=
  propLogic6 _ _ fact651 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact656 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact657 : LocallyCompactSpace ℕ :=
  propLogic33 _ _ _ fact655 fact656 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact658 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic7 _ _ fact657 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact659 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic43 _ _ _ _ fact654 fact658 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact660 : Countable ℕ :=
  have h1209 : Countable ℕ := inferInstance
  let : Countable ℕ := h1209
  (by
    let X := ℕ
    let h_countable := h1209
    exact (inferInstance))
theorem fact661 : Countable (OnePoint ℕ) :=
  propLogic2 _ _ fact660 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact662 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic6 _ _ fact651 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact663 : T0Space ℕ :=
  propLogic6 _ _ fact662 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact664 : T0Space (OnePoint ℕ) :=
  propLogic2 _ _ fact663 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact665 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact194 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact666 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact200 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact667 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact668 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact667 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact669 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact199 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact670 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic7 _ _ fact210 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact671 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact670 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact672 : PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact219 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact673 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact221 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact674 : Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact315 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact675 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact233 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact676 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact236 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact677 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact193 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact678 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1242 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact679 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact220 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact246 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact681 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact249 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact682 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact253 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact683 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact257 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact684 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic20 _ _ fact261 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact685 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1257 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact686 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1260 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact687 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact252 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact688 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1265 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact689 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact690 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact222 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact691 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact228 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact692 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact234 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact693 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact258 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact694 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact262 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact695 : ¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h1280 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition241
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact696 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1284 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1284
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact697 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ fact211 fact696 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact698 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact699 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact698 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact700 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic7 _ _ fact699 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact701 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ fact221 fact700 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact702 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact703 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ fact315 fact702 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact704 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact705 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact706 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic98 _ _ _ _ fact702 fact698 fact705 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition707 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h1301 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h1302 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1301
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h1302
  have h1300 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1301
    let h_nonempty := h1302
    exact (inferInstance))
  exact h1300
theorem fact708 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h1303 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition707
  propLogic15 _ _ _ fact706 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact709 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact705 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact710 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact698 fact709 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact711 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1310 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  have _h1311 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition707
  propLogic15 _ _ _ fact710 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact712 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact713 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ fact261 fact712 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact714 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact715 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact716 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact714 fact715 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact717 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact714 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact718 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact715 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact719 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact717 fact718 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact720 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1327 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1327
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact721 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact715 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact722 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact718 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact723 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact724 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic45 _ _ _ fact722 fact723 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact725 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact724 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition726 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1337 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1338 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1337
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1338
  have h1336 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1337
    let h_nonempty := h1338
    exact (inferInstance))
  exact h1336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1340 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1340
theorem fact728 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1339 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1341 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic63 _ _ _ _ _ _ _ fact720 fact721 fact725 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact729 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact717 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact730 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact729 fact722 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact731 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact732 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1348 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1349 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic58 _ _ _ _ _ fact731 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact733 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1353 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1353
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact734 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact735 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact733 fact734 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact736 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact737 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic7 _ _ fact736 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact738 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact718 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact739 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact737 fact738 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact740 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact714 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact741 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic7 _ _ fact740 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact742 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic7 _ _ fact721 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact743 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact741 fact742 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact744 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1372 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1372
  have h1373 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1372
    let h_countable_bounded := h1373
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact745 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact746 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1375 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1376 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact745 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact747 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact748 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1379 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1380 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact747 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact750 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact749 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact751 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1385 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1386 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact750 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact752 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact714 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact753 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact715 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact754 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact752 fact753 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact755 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic27 _ _ _ fact755 fact747 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact757 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact756 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact758 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1400 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1401 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic62 _ _ _ fact757 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact759 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact740 fact721 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact760 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic3 _ _ fact731 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact761 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1408 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1409 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic28 _ _ _ fact760 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact762 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1412 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1413 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic31 _ _ _ _ _ fact749 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact763 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact764 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1418 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic24 _ _ fact763 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact765 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact756 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact766 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1423 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1424 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact765 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact767 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic33 _ _ _ fact755 fact714 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact768 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact769 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic33 _ _ _ fact768 fact715 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact770 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact767 fact769 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact771 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact755 fact768 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact772 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact747 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact773 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1437 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1438 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact772 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact774 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact772 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact775 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1443 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1444 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact774 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact776 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1447 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1448 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic31 _ _ _ _ _ fact756 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact777 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact778 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact777 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact779 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact778 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact780 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact763 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact781 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ _ fact779 fact780 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact782 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact781 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact783 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1462 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1463 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact782 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact784 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact785 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact786 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic34 _ _ _ fact784 fact785 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition787 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h1469 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h1469
theorem fact788 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1468 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1470 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic28 _ _ _ fact786 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact789 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact790 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact789 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact791 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1475 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1476 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic28 _ _ _ fact790 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact792 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact793 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic7 _ _ fact792 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact794 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact793 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact795 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact796 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact795 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact797 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have _h1485 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1486 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic63 _ _ _ _ _ _ _ fact720 fact794 fact796 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact798 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1489 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1490 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic28 _ _ _ fact789 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact799 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic18 _ _ _ fact736 fact792 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact800 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic7 _ _ fact799 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact801 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic7 _ _ fact792 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact802 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic18 _ _ _ fact733 fact801 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact803 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic18 _ _ _ fact737 fact793 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact804 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic7 _ _ fact794 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact805 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic18 _ _ _ fact741 fact804 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact806 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1507 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1508 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic14 _ _ _ fact747 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact807 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact808 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic7 _ _ fact807 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact809 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic18 _ _ _ fact752 fact808 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact810 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic18 _ _ _ fact740 fact794 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact811 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1517 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1518 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic31 _ _ _ _ _ fact749 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact812 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1521 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1522 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic14 _ _ _ fact765 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact813 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1525 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1526 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic28 _ _ _ fact785 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact814 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic18 _ _ _ fact755 fact784 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact815 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1531 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition726
  have _h1532 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition787
  propLogic31 _ _ _ _ _ fact756 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact816 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1535 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1536 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact460 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact817 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1539 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1540 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact466 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact818 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1543 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1544 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic57 _ _ _ _ _ _ _ fact471 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact819 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1547 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1548 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact465 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact820 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact472 fact397 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact821 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic7 _ _ fact820 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact822 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic7 _ _ fact397 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact823 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact474 fact822 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact824 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact475 fact398 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact825 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact482 fact400 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact826 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact827 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1563 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1564 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic28 _ _ _ fact826 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact828 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact462 fact416 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact829 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1569 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1570 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact487 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact830 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact831 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1573 : Nonempty (CofiniteTopology ℕ) := condition470
  propLogic24 _ _ fact830 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact832 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1576 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1577 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic62 _ _ _ fact490 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact833 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact481 fact399 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact834 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1582 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1583 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic31 _ _ _ _ _ fact492 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact835 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact836 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1588 : Nonempty (CofiniteTopology ℕ) := condition470
  propLogic24 _ _ fact835 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact837 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1591 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1592 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact464 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact838 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1595 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1596 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic28 _ _ _ fact444 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact839 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact493 fact413 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact840 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact841 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1603 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1604 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic28 _ _ _ fact840 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact842 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1607 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1608 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact494 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact843 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1611 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1612 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic31 _ _ _ _ _ fact463 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact844 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1615 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h1616 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact496 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact845 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition846 : Nonempty TopologyByExample.Helly.Space := by
  have h1619 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1621 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1621
theorem fact848 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1620 : Nonempty TopologyByExample.Helly.Space := condition846
  have _h1622 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic68 _ _ _ _ _ fact845 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact849 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact850 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact851 : CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact849 fact850 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact852 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact853 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ fact852 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact854 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact855 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact854 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact856 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ fact855 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact857 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact858 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact859 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic32 _ _ _ fact856 fact858 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact860 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ _ fact853 fact859 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact861 : ¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1639 : Nonempty TopologyByExample.Helly.Space := condition846
  have _h1640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic22 _ _ _ fact860 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact862 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact849 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact863 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic18 _ _ _ fact852 fact862 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact864 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic18 _ _ _ fact863 fact862 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact865 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ fact864 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact866 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact867 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact866 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact868 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic7 _ _ fact867 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact869 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact865 fact868 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact870 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact871 : ¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1657 : Nonempty TopologyByExample.Helly.Space := condition846
  have _h1658 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic15 _ _ _ fact870 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact872 : T1Space TopologyByExample.Helly.Space :=
  propLogic7 _ _ fact852 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact873 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ fact872 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact874 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact875 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic7 _ _ fact874 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact876 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact873 fact875 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact877 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact878 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact879 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic7 _ _ fact878 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact880 : FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact877 fact879 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact881 : LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact864 fact867 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact882 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact883 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1675 : Nonempty TopologyByExample.Helly.Space := condition846
  have _h1676 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic15 _ _ _ fact882 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact884 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact885 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact884 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact886 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1681 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic24 _ _ fact885 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact887 : T0Space TopologyByExample.Helly.Space :=
  propLogic7 _ _ fact872 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact888 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic7 _ _ fact874 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact889 : T0Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact887 fact888 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact890 : AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact303 fact715 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact891 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact892 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact891 fact718 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact893 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic7 _ _ fact358 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition894 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1698 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1698
theorem fact895 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1699 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1700 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic63 _ _ _ _ _ _ _ fact893 fact721 fact725 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact896 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact891 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact897 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact896 fact722 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact898 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1707 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1708 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic58 _ _ _ _ _ fact731 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact899 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1711 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact295 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact900 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact891 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact901 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact900 fact738 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact902 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact305 fact742 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact903 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact904 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact314 fact903 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact905 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact906 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact905 fact723 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact907 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact908 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1727 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1728 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact907 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact909 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact910 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact909 fact753 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact911 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact912 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact913 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact912 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact914 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact911 fact913 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact915 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic76 _ _ _ fact900 fact914 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact916 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1743 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1744 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic62 _ _ _ fact915 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact917 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact304 fact721 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact918 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1749 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1750 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact340 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact919 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic45 _ _ _ fact897 fact906 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact920 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic45 _ _ _ fact314 fact909 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact921 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic45 _ _ _ fact903 fact753 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact922 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact920 fact921 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact923 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic37 _ _ _ fact358 fact359 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact924 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact923 fact724 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact925 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact359 fact303 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact926 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact925 fact769 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact927 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact359 fact768 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact928 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact929 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact928 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact930 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact911 fact929 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact931 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic42 _ _ _ fact358 fact930 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact932 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1777 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact931 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact933 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact934 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic45 _ _ _ fact911 fact314 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact935 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic41 _ _ _ fact934 fact912 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact936 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic27 _ _ _ fact933 fact935 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact937 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1787 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1788 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact936 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact938 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact923 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact939 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact938 fact725 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact940 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1795 : Nonempty TopologyByExample.KhalimskyLine := condition894
  have _h1796 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition727
  propLogic14 _ _ _ fact914 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact941 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact942 : BaireSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact941 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OmegaOne)))
theorem fact943 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact944 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact943 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition945 : Nonempty TopologyByExample.OmegaOne := by
  have h1803 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1803
theorem fact946 : BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1804 : Nonempty TopologyByExample.OmegaOne := condition945
  have _h1805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic67 _ _ _ _ _ _ _ fact942 fact867 fact944 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact947 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1808 : Nonempty TopologyByExample.OmegaOne := condition945
  have _h1809 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic68 _ _ _ _ _ fact845 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact948 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact949 : ¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1812 : Nonempty TopologyByExample.OmegaOne := condition945
  have _h1813 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic22 _ _ _ fact948 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact950 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact951 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1819 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1818 : T2Space TopologyByExample.OmegaOne := propLogic6 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact950 h1819
    exact h1818
theorem fact952 : T1Space TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact951 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact953 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic45 _ _ _ fact941 fact952 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact954 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact955 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic99 _ _ _ _ fact951 fact953 fact954 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact956 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic18 _ _ _ fact951 fact954 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact957 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic18 _ _ _ fact956 fact954 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact958 : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogic30 _ _ _ fact955 fact957 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
theorem fact959 : PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact958 fact866 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact960 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic7 _ _ fact957 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact961 : TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact960 fact868 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact962 : LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact957 fact867 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact963 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1838 : Nonempty TopologyByExample.OmegaOne := condition945
  have _h1839 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic15 _ _ _ fact882 («conditional_rule.product-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact964 : T0Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact941 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact965 : T0Space ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact964 fact888 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition966 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1846 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1846
theorem fact967 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1847 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1848 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact194 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact968 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1851 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1852 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact200 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact969 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1855 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1856 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic100 _ _ _ _ _ _ _ fact667 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact970 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1859 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1860 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact199 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact971 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact972 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1863 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1864 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic29 _ _ _ _ _ fact971 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact973 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact974 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact973 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact975 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact974 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact976 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact975 fact219 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact977 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact973 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact978 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact977 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact979 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact978 fact221 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact980 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact981 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact980 fact315 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact982 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact983 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact982 fact233 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact984 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1883 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1884 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact236 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact985 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1887 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  propLogic24 _ _ fact193 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact986 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact987 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1892 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1893 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic74 _ _ _ fact986 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact988 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact977 fact220 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact989 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact971 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact990 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1900 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1901 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact989 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact991 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1904 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1905 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic73 _ _ _ _ _ fact246 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact992 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1908 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  propLogic24 _ _ fact249 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact993 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1911 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1912 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact253 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact994 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact995 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact994 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact996 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact995 fact973 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact997 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact996 fact257 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact998 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic30 _ _ _ fact995 fact261 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact999 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1000 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1001 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1000 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1002 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ _ _ fact980 fact999 fact1001 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1003 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1927 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1928 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic22 _ _ _ fact1002 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1004 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact667 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1005 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic11 _ _ _ _ fact211 fact315 fact1004 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1006 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1935 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1936 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact1005 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1007 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1939 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1940 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic73 _ _ _ _ _ fact252 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1008 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact1005 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1009 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic13 _ _ _ fact261 fact1008 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1010 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1947 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1948 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition196
  propLogic15 _ _ _ fact1009 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1011 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic7 _ _ fact994 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1012 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h1953 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1954 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic63 _ _ _ _ _ _ _ fact1011 fact399 fact415 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1013 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1957 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1958 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic61 _ _ _ _ _ fact971 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1014 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact975 fact398 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1015 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact978 fact400 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1016 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact982 fact416 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1017 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1967 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  propLogic24 _ _ fact830 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1018 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact971 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1019 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1972 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1973 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic62 _ _ _ fact1018 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1020 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact977 fact399 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1021 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic37 _ _ _ fact994 fact995 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1022 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact1021 fact414 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1023 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1982 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1983 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic28 _ _ _ fact444 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1024 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact995 fact413 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1025 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1988 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1989 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact1002 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1026 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1018 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1027 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1994 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h1995 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact1026 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1028 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1021 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1029 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic18 _ _ _ fact1028 fact415 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1030 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1031 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1030 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1032 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic32 _ _ _ fact1031 fact1001 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1033 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2006 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h2007 : Nonempty TopologyByExample.SpecRealSpace := condition428
  propLogic14 _ _ _ fact1032 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1034 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1035 : Nonempty TopologyByExample.RealScottSpace := by
  have h2010 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h2010
theorem fact1036 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2011 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2012 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic101 _ _ _ _ _ _ _ fact1034 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1037 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2015 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2016 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic68 _ _ _ _ _ fact845 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1038 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1039 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact1038 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1040 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic7 _ _ fact1039 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1041 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact1040 fact868 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1042 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact1043 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2025 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2026 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic22 _ _ _ fact1042 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1044 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact1045 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic7 _ _ fact1044 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1046 : FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact1045 fact879 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1047 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact845 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1048 : ¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2035 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2036 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic74 _ _ _ fact1047 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1049 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact1039 fact867 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1050 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact1051 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic27 _ _ _ fact1050 fact1042 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact1052 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1051 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact1053 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2045 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2046 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic22 _ _ _ fact1052 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1054 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact1055 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2049 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2050 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic22 _ _ _ fact1054 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1056 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic30 _ _ _ fact1050 fact888 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1057 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic3 _ _ fact1042 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact1058 : ¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2057 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2058 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic22 _ _ _ fact1057 («conditional_rule.product-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1059 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact1047 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1060 : ¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2063 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic15 _ _ _ fact1059 («conditional_rule.product-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1061 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2067 : Nonempty TopologyByExample.RealScottSpace := condition1035
  have _h2068 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic75 _ _ _ _ _ fact1051 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1062 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1063 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact1064 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2075 : Nonempty TopologyByExample.Telophase := condition195
  have _h2076 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic22 _ _ _ fact1063 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1065 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2079 : Nonempty TopologyByExample.Telophase := condition195
  have _h2080 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic22 _ _ _ fact1062 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1066 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact1067 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2083 : Nonempty TopologyByExample.Telophase := condition195
  have _h2084 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic100 _ _ _ _ _ _ _ fact1066 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1068 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic36 _ _ _ fact256 fact1063 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1069 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2089 : Nonempty TopologyByExample.Telophase := condition195
  have _h2090 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic22 _ _ _ fact1068 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1070 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2093 : Nonempty TopologyByExample.Telophase := condition195
  have _h2094 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic29 _ _ _ _ _ fact206 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1071 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic7 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1072 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic30 _ _ _ fact209 fact1071 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1073 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2101 : Nonempty TopologyByExample.Telophase := condition195
  have _h2102 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic22 _ _ _ fact214 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1074 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic30 _ _ _ fact218 fact308 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1075 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2107 : Nonempty TopologyByExample.Telophase := condition195
  have _h2108 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic22 _ _ _ fact227 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1076 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2111 : Nonempty TopologyByExample.Telophase := condition195
  have _h2112 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic15 _ _ _ fact321 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1077 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact1078 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2115 : Nonempty TopologyByExample.Telophase := condition195
  have _h2116 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic15 _ _ _ fact1077 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1079 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact1080 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic7 _ _ fact1079 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact1081 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact306 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1082 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic30 _ _ _ fact1080 fact1081 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1083 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic36 _ _ _ fact287 fact1077 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1084 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2127 : Nonempty TopologyByExample.Telophase := condition195
  have _h2128 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic74 _ _ _ fact1083 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1085 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic30 _ _ _ fact217 fact307 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1086 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2133 : Nonempty TopologyByExample.Telophase := condition195
  have _h2134 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic22 _ _ _ fact243 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1087 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic36 _ _ _ fact256 fact1063 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1088 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2139 : Nonempty TopologyByExample.Telophase := condition195
  have _h2140 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic75 _ _ _ _ _ fact1087 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1089 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic45 _ _ _ fact316 fact1081 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1090 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic30 _ _ _ fact1079 fact1089 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1091 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic27 _ _ _ fact360 fact321 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1092 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact1091 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1093 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2151 : Nonempty TopologyByExample.Telophase := condition195
  have _h2152 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic15 _ _ _ fact1092 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1094 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic33 _ _ _ fact360 fact306 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1095 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic30 _ _ _ fact256 fact1094 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1096 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic30 _ _ _ fact260 fact360 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1097 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact1098 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2161 : Nonempty TopologyByExample.Telophase := condition195
  have _h2162 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic15 _ _ _ fact1097 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1099 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact1097 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1100 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2167 : Nonempty TopologyByExample.Telophase := condition195
  have _h2168 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic15 _ _ _ fact1099 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1101 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2171 : Nonempty TopologyByExample.Telophase := condition195
  have _h2172 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic73 _ _ _ _ _ fact1091 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1102 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact1099 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1103 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic13 _ _ _ fact360 fact1102 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1104 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2179 : Nonempty TopologyByExample.Telophase := condition195
  have _h2180 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic15 _ _ _ fact1103 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1105 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1106 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1107 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1108 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic1 _ _ fact1107 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1109 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic1 _ _ fact1107 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact1110 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic1 _ _ fact1109 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact1111 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic6 _ _ fact1105 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact1112 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic6 _ _ fact1111 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact1113 : SigmaCompactSpace ℚ :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact1114 : ¬(BaireSpace ℚ) :=
  propLogic70 _ _ _ _ _ fact1112 fact1113 fact142 fact1107 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact1115 : TopologyByExample.KCSpace ℚ :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact1116 : TopologyByExample.CoherentSpace ℚ :=
  propLogic7 _ _ fact1115 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact1117 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1118 : ¬(PrespectralSpace ℚ) :=
  propLogic1 _ _ fact1107 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact1119 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact1120 : ParacompactSpace ℚ :=
  propLogic6 _ _ fact122 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1121 : NormalSpace ℚ :=
  propLogic18 _ _ _ fact1120 fact142 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1122 : R0Space ℚ :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact1123 : CompletelyRegularSpace ℚ :=
  propLogic18 _ _ _ fact1121 fact1122 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact1124 : TopologyByExample.SoberSpace ℚ :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact1125 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic34 _ _ _ fact1124 fact1107 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact1126 : T1Space ℚ :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1127 : TopologyByExample.DSpace ℚ :=
  propLogic7 _ _ fact1126 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1128 : ¬(Finite ℚ) :=
  propLogic3 _ _ fact1119 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact1129 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic3 _ _ fact1117 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1130 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic44 _ _ _ _ fact121 fact123 fact1107 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (ℚ)))
theorem fact1131 : TopologyByExample.TDSpace ℚ :=
  propLogic7 _ _ fact1126 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1132 : T0Space ℚ :=
  propLogic7 _ _ fact1126 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1133 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic6 _ _ fact1115 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1134 : ZeroDimensionalSpace ℚ :=
  propLogic46 _ _ _ fact121 fact1123 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1135 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact1136 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h2238 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h2238
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact1137 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1136 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1138 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ _ fact712 fact1136 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1139 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2244 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2244
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1140 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic7 _ _ fact1139 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1141 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1142 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1141 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1143 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact704 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1144 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic102 _ _ _ _ fact702 fact699 fact704 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1145 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1144 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact1142 fact1137 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1147 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact702 fact1146 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1148 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact830 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1149 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact1150 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact1149 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1151 : BaireSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instBaireSpace
theorem fact1152 : TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace :=
  propLogic7 _ _ fact397 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1153 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact1154 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic36 _ _ _ fact397 fact1153 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact1156 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact840 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1157 : ¬(TotallySeparatedSpace TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact1156 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1158 : ¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic13 _ _ _ fact413 fact1157 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1159 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1160 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1161 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1162 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic7 _ _ fact1161 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1163 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1160 fact1162 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1164 : BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic19 _ _ _ fact1159 fact1163 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1165 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1166 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1167 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic30 _ _ _ fact1165 fact1166 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1168 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact211 fact1071 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1169 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1167 fact1168 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1170 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact1169 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1171 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ fact696 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1172 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact1173 : CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1171 fact1172 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1174 : CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic19 _ _ _ fact1170 fact1173 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1175 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic30 _ _ _ fact978 fact302 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1176 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1175 fact309 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1177 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact1176 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1178 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ fact700 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1179 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1180 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1179 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1181 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic7 _ _ fact1180 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1182 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1178 fact1181 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1183 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic19 _ _ _ fact1177 fact1182 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1184 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic30 _ _ _ fact980 fact313 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1185 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1184 fact317 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1186 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact1185 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1187 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ fact702 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1188 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1189 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic30 _ _ _ fact1188 fact1161 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1190 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1187 fact1189 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1191 : Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic19 _ _ _ fact1186 fact1190 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1192 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact322 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1193 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact1192 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1194 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic22 _ _ _ fact1193 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1195 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2339 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h2340 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic15 _ _ _ fact270 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1196 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic22 _ _ _ fact1195 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1197 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact1196 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1198 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic22 _ _ _ fact1197 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1199 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic30 _ _ _ fact995 fact269 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1200 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1199 fact361 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1201 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact1200 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1202 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ fact712 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1203 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1204 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic7 _ _ fact1203 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1205 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1202 fact1204 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1206 : T0Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic19 _ _ _ fact1201 fact1205 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1207 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2363 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  let : Nonempty TopologyByExample.PosetTwoZeros := h2363
  have h2364 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  let : Nonempty TopologyByExample.NatTopScottSpace := h2364
  have h2362 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1208 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h2365 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1207
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2365
  have h2361 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h2361
theorem fact1209 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h2366 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition1208
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1210 : ¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic22 _ _ _ fact1209 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1211 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1212 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic7 _ _ fact1211 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact1213 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact884 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1214 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic27 _ _ _ fact1212 fact1213 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact1215 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic23 _ _ _ fact872 fact1214 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact1216 : ¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact1215 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1217 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ fact872 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
theorem fact1218 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic36 _ _ _ fact1217 fact1215 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact1219 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact1218 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
theorem fact1220 : ¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact1219 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1221 : ¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact1218 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1222 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2391 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h2392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic58 _ _ _ _ _ fact845 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1223 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic81 _ _ _ fact1222 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1224 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic18 _ _ _ fact474 fact850 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1225 : CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic82 _ _ _ fact849 fact1224 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1226 : ¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact860 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1227 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic18 _ _ _ fact482 fact868 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1228 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic82 _ _ _ fact865 fact1227 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1229 : ¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact1213 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1230 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic18 _ _ _ fact462 fact875 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1231 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic82 _ _ _ fact873 fact1230 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1232 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact885 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact1233 : ¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact1232 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1234 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic18 _ _ _ fact489 fact879 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1235 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic82 _ _ _ fact877 fact1234 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1236 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic18 _ _ _ fact481 fact867 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1237 : LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic82 _ _ _ fact864 fact1236 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1238 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic35 _ _ _ fact852 fact857 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1239 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact1238 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact1240 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact1239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic36 _ _ _ fact1217 fact1215 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact1242 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact1241 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1243 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic90 _ _ _ fact885 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1244 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2437 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h2438 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic14 _ _ _ fact464 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1245 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic81 _ _ _ fact1244 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1246 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic7 _ _ fact874 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1247 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic18 _ _ _ fact491 fact1246 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1248 : TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic82 _ _ _ fact1217 fact1247 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1249 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic18 _ _ _ fact493 fact888 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1250 : T0Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic82 _ _ _ fact887 fact1249 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1251 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2453 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h2454 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition847
  propLogic31 _ _ _ _ _ fact463 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1252 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic81 _ _ _ fact1251 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1253 : ¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact460 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1254 : ¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact466 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1255 : ¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact471 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1256 : ¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact465 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1257 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
theorem fact1258 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact1257 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
theorem fact1259 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact1258 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
theorem fact1260 : TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1259 fact473 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1261 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
theorem fact1262 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact1261 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact1263 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact1262 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
theorem fact1264 : ¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic22 _ _ _ fact1263 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1265 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
theorem fact1266 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic27 _ _ _ fact1257 fact1265 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact1267 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact1266 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact1268 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact1267 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact1269 : ¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic22 _ _ _ fact1268 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1270 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact1257 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
theorem fact1271 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic34 _ _ _ fact1270 fact1267 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact1272 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic22 _ _ _ fact1271 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1273 : T1Space TopologyByExample.KTopology :=
  propLogic7 _ _ fact1257 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
theorem fact1274 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
theorem fact1275 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic41 _ _ _ fact1273 fact1274 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
theorem fact1276 : ¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic22 _ _ _ fact1275 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1277 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact1273 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
theorem fact1278 : TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1277 fact462 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1279 : ¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact487 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1280 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
theorem fact1281 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic7 _ _ fact1280 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
theorem fact1282 : FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1281 fact489 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1283 : ¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic22 _ _ _ fact1267 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact1263 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic22 _ _ _ fact1284 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1286 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact492 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1287 : SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1280 fact488 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1288 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact464 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1289 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic7 _ _ fact1273 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
theorem fact1290 : TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1289 fact491 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1291 : T0Space TopologyByExample.KTopology :=
  propLogic7 _ _ fact1273 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
theorem fact1292 : T0Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact1291 fact493 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1293 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact463 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
theorem fact1294 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1295 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2533 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2532 : T2Space TopologyByExample.OpenLongRay := propLogic6 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1294 h2533
    exact h2532
theorem fact1296 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ fact1295 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact1297 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1298 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact1295 fact1297 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1299 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact1298 fact1297 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1300 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ fact1299 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1301 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic43 _ _ _ _ fact1296 fact1300 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1302 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact402 fact308 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1303 : TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1301 fact1302 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1304 : ¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2547 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h2548 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic28 _ _ _ fact321 («conditional_rule.product-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1305 : ¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact1304 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1306 : T1Space TopologyByExample.OpenLongRay :=
  propLogic7 _ _ fact1295 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1307 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact1306 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1308 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ fact1307 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1309 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1310 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact1309 fact1094 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1311 : TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1308 fact1310 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1312 : T0Space TopologyByExample.OpenLongRay :=
  propLogic7 _ _ fact1306 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1313 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact1312 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1314 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact447 fact360 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1315 : T0Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact1313 fact1314 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1316 : ¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2573 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition372
  have _h2574 : Nonempty TopologyByExample.NatUpperSpace := condition274
  propLogic28 _ _ _ fact1097 («conditional_rule.product-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1317 : ¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact1316 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1318 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1319 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact306 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1320 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact299 fact1319 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1321 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1066 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1322 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact1319 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1323 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact300 fact1322 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1324 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic7 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1325 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact285 fact1324 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1326 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1166 fact1071 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1327 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1328 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic7 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1329 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1327 fact1328 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1330 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact302 fact308 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1331 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact313 fact316 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1332 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact321 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1333 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic46 _ _ _ fact313 fact300 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1334 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic7 _ _ fact1333 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1335 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1334 fact1081 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1336 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic36 _ _ _ fact284 fact326 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1337 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1336 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1338 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact301 fact307 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1339 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact1340 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic45 _ _ _ fact300 fact1339 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1341 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1342 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1340 fact1341 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1343 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1333 fact1089 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1344 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1092 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1345 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact270 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1346 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact269 fact360 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1347 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1348 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1347 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1349 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact1347 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1350 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1349 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1351 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1091 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1352 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact1349 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1353 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic13 _ _ _ fact269 fact1352 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1354 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1353 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1355 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic45 _ _ _ fact300 fact1339 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1356 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact1355 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1357 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  have _h2653 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h2654 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic67 _ _ _ _ _ _ _ fact1011 fact301 fact1356 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1358 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic19 _ _ _ fact605 fact1357 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1359 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2659 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h2660 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic29 _ _ _ _ _ fact971 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1360 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact1359 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1361 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic19 _ _ _ fact613 fact1184 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1362 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact614 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1363 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact973 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1364 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic30 _ _ _ fact1363 fact1334 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1365 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic19 _ _ _ fact616 fact1364 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1366 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1367 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic45 _ _ _ fact980 fact1363 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1368 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic30 _ _ _ fact1367 fact1333 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1369 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic19 _ _ _ fact619 fact1368 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1370 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact622 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1371 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact1195 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1372 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic19 _ _ _ fact620 fact1199 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1373 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact624 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1374 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact625 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1375 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact621 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1376 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic22 _ _ _ fact627 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1377 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1378 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1377 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1379 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1380 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic45 _ _ _ fact1377 fact1379 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1381 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1380 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1382 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2704 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2704
theorem fact1383 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2703 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h2705 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1382
  propLogic63 _ _ _ _ _ _ _ fact1011 fact1378 fact1381 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1384 : BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact630 fact1383 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1385 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2710 : Nonempty TopologyByExample.PosetTwoZeros := condition966
  have _h2711 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1382
  propLogic61 _ _ _ _ _ fact971 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1386 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic15 _ _ _ fact1385 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1387 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1388 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic18 _ _ _ fact1165 fact1387 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1389 : CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact634 fact1388 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1390 : ¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic22 _ _ _ fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1391 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1392 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic7 _ _ fact1391 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1393 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic18 _ _ _ fact1363 fact1392 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1394 : FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact640 fact1393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1395 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact974 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1396 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic18 _ _ _ fact1395 fact1377 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1397 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic18 _ _ _ fact982 fact1379 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1398 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic45 _ _ _ fact1396 fact1397 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1399 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact642 fact1398 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1400 : ¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic22 _ _ _ fact644 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1401 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic22 _ _ _ fact646 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1402 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1403 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic18 _ _ _ fact995 fact1402 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1404 : T0Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact643 fact1403 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1405 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic22 _ _ _ fact645 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1406 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1407 : T2Space ℝ :=
  propLogic6 _ _ fact1406 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1408 : T1Space ℝ :=
  propLogic7 _ _ fact1407 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1409 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact1410 : PreconnectedSpace ℝ :=
  propLogic7 _ _ fact1409 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact1411 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1412 : Nonempty ℝ := by
  have h2757 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h2757
theorem fact1413 : ¬(Subsingleton ℝ) :=
  have _h2758 : Nonempty ℝ := condition1412
  propLogic3 _ _ fact1411 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact1414 : ¬(DiscreteTopology ℝ) :=
  propLogic76 _ _ _ fact1410 fact1413 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1415 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic23 _ _ _ fact1408 fact1414 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact1416 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h2762 : Nonempty ℝ := condition1412
  have _h2763 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1415 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact1417 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1416 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1418 : TopologyByExample.KCSpace ℝ :=
  propLogic7 _ _ fact1407 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact1419 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1420 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact1419 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact1421 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic32 _ _ _ fact1410 fact1420 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact1422 : ¬(PrespectralSpace ℝ) :=
  propLogic4 _ _ _ fact1418 fact1421 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact1423 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic1 _ _ fact1422 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact1424 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h2778 : Nonempty ℝ := condition1412
  have _h2779 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1423 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact1425 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1424 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1426 : TopologyByExample.TDSpace ℝ :=
  propLogic7 _ _ fact1408 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact1427 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic36 _ _ _ fact1426 fact1415 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact1428 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h2788 : Nonempty ℝ := condition1412
  have _h2789 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1427 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact1429 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1428 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1430 : T2Space (ℝ × ℝ) :=
  propLogic104 _ _ fact1407 fact1407 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1431 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic7 _ _ fact1430 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact1432 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic7 _ _ fact1431 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact1433 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact472 fact284 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1434 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic7 _ _ fact1433 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1435 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic82 _ _ _ fact1432 fact1434 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1436 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h2806 : Nonempty ℝ := condition1412
  have _h2807 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1419 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1437 : ¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1436 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1438 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h2812 : Nonempty ℝ := condition1412
  have _h2813 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1422 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact1439 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1438 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1440 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1441 : LocallyCompactSpace ℝ :=
  propLogic45 _ _ _ fact1410 fact1440 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact1442 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic7 _ _ fact1441 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact1443 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic104 _ _ fact1442 fact1442 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1444 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact482 fact302 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1445 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic82 _ _ _ fact1443 fact1444 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1446 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact1447 : ¬(Countable ℝ) :=
  propLogic76 _ _ _ fact1446 fact1413 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact1448 : ¬(Countable (ℝ × ℝ)) :=
  have _h2830 : Nonempty ℝ := condition1412
  have _h2831 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1447 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1449 : ¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1448 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1450 : TopologyByExample.DSpace ℝ :=
  propLogic7 _ _ fact1408 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact1451 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic104 _ _ fact1450 fact1450 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1452 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact462 fact1339 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1453 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic82 _ _ _ fact1451 fact1452 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1454 : ¬(Finite ℝ) :=
  propLogic3 _ _ fact1419 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact1455 : ¬(Finite (ℝ × ℝ)) :=
  have _h2846 : Nonempty ℝ := condition1412
  have _h2847 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1454 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact1456 : ¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1455 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1457 : SecondCountableTopology ℝ :=
  propLogic6 _ _ fact1440 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1458 : FirstCountableTopology ℝ :=
  propLogic7 _ _ fact1457 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1459 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic104 _ _ fact1458 fact1458 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1460 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact489 fact1334 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1461 : FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic82 _ _ _ fact1459 fact1460 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1462 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic104 _ _ fact1441 fact1441 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1463 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact481 fact301 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1464 : LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic82 _ _ _ fact1462 fact1463 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic3 _ _ fact1419 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact1466 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h2870 : Nonempty ℝ := condition1412
  have _h2871 : Nonempty ℝ := condition1412
  propLogic103 _ _ fact1465 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact1467 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1466 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic36 _ _ _ fact1426 fact1415 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact1469 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h2878 : Nonempty ℝ := condition1412
  have _h2879 : Nonempty ℝ := condition1412
  propLogic105 _ _ _ fact1468 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact1470 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic90 _ _ _ fact1469 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1471 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic104 _ _ fact1457 fact1457 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1472 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact488 fact1333 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1473 : SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic82 _ _ _ fact1471 fact1472 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1474 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2890 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h2891 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic14 _ _ _ fact464 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1475 : ¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic81 _ _ _ fact1474 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1476 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2896 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h2897 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic28 _ _ _ fact270 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1477 : ¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic81 _ _ _ fact1476 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1478 : T0Space ℝ :=
  propLogic7 _ _ fact1408 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1479 : T0Space (ℝ × ℝ) :=
  propLogic104 _ _ fact1478 fact1478 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1480 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact493 fact269 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1481 : T0Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic82 _ _ _ fact1479 fact1480 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1482 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2910 : Nonempty (CofiniteTopology ℕ) := condition470
  have _h2911 : Nonempty TopologyByExample.NatTopScottSpace := condition333
  propLogic31 _ _ _ _ _ fact463 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1483 : ¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic81 _ _ _ fact1482 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1484 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic14 _ _ _ fact971 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1485 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact1363 fact808 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1486 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic45 _ _ _ fact1395 fact982 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1487 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact1488 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact1486 fact1487 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1489 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact1367 fact807 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1490 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact995 fact784 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1491 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ _ fact709 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1492 : ¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1491 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1493 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ _ fact705 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1494 : ¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1493 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1495 : ¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1066 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1496 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1497 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1496 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1498 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1497 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1499 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1498 fact698 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1500 : TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1499 fact1322 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1501 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2948 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2948
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1502 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1501 fact696 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1503 : CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1502 fact1071 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1504 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ _ fact704 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1505 : ¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1504 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1506 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1496 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1507 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic7 _ _ fact1506 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1508 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1507 fact700 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1509 : TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1508 fact308 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1510 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1511 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2968 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h2968
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h2968
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact1512 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic21 _ _ _ _ fact1510 fact1496 fact1511 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1513 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1512 fact702 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1514 : Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1513 fact316 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1515 : ¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact321 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1516 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic7 _ _ fact1511 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1517 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1516 fact1140 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1518 : FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1517 fact1081 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1519 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1506 fact699 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1520 : LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1519 fact307 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact1522 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ _ fact1521 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1523 : ¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1522 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1524 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1511 fact1139 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1525 : SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1524 fact1089 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1526 : ¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1092 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1527 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ _ fact710 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1528 : ¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic14 _ _ _ fact1527 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1529 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1510 fact712 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1530 : T0Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic80 _ _ _ fact1529 fact360 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1531 : ¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1091 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1532 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1533 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic19 _ _ _ fact548 fact1532 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1534 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact605 fact1383 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1535 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic19 _ _ _ fact1533 fact1534 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1536 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic15 _ _ _ fact1385 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1537 : ¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic15 _ _ _ fact1536 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1538 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic22 _ _ _ fact614 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1539 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic15 _ _ _ fact1538 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1540 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic19 _ _ _ fact564 fact808 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1541 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact616 fact1393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1542 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic19 _ _ _ fact1540 fact1541 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1543 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic19 _ _ _ fact567 fact1487 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1544 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact618 fact1398 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1545 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic19 _ _ _ fact1543 fact1544 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1546 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic22 _ _ _ fact568 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1547 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic22 _ _ _ fact1546 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1548 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic22 _ _ _ fact622 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1549 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic15 _ _ _ fact1548 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1550 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic19 _ _ _ fact570 fact784 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1551 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic19 _ _ _ fact620 fact1403 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1552 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic19 _ _ _ fact1550 fact1551 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic22 _ _ _ fact621 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1554 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic15 _ _ _ fact1553 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1555 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic22 _ _ _ fact786 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1556 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic22 _ _ _ fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1557 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact1532 fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1558 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic22 _ _ _ fact789 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1559 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic7 _ _ fact792 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1560 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact1559 fact633 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1561 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact801 fact634 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1562 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact804 fact636 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1563 : ¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact637 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1564 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact638 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1565 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact639 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1566 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact808 fact640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1567 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact641 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1568 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact794 fact635 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1569 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact1487 fact642 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1570 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact644 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1571 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact646 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1572 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic22 _ _ _ fact785 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1573 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic19 _ _ _ fact784 fact643 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1574 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact647 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1575 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact648 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1576 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact645 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1577 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic15 _ _ _ fact650 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1578 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic18 _ _ _ fact1378 fact1381 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1579 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic82 _ _ _ fact1578 fact1557 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1580 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1581 : TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic82 _ _ _ fact1580 fact1560 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1582 : CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic82 _ _ _ fact1387 fact1561 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1583 : ¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic81 _ _ _ fact1564 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1584 : FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic82 _ _ _ fact1392 fact1566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1585 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic45 _ _ _ fact1377 fact1379 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1586 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic82 _ _ _ fact1585 fact1569 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1587 : ¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic81 _ _ _ fact1570 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1588 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic81 _ _ _ fact1571 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1589 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic82 _ _ _ fact1402 fact1573 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1590 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic81 _ _ _ fact1576 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1591 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact1592 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1593 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1594 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact1595 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic40 _ _ _ fact224 fact1591 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact1596 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact1594 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1597 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic40 _ _ _ fact217 fact214 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
