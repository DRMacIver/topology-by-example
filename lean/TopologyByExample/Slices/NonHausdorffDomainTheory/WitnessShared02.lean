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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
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
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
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
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
theorem fact0 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem fact1 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
theorem fact2 : ¬(AlexandrovDiscrete TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact3 : Countable TopologyByExample.ArensSpace := inferInstance
theorem fact4 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact5 : ¬(TopologyByExample.CSpace TopologyByExample.ArensSpace) :=
  propLogic7 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact6 : ¬(TopologyByExample.BSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ArensSpace)))
theorem fact7 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact8 : BaireSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensSpace)))
theorem fact9 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact10 : T0Space TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact11 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic47 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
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
  have h24 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic46 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact16 fact1 h27
  exact h24
theorem fact18 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic90 _ _ _ _ fact12 fact3 fact17 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact19 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic91 _ _ _ _ fact3 fact12 fact4 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact20 : ¬(PrespectralSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact21 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace :=
  propLogic12 _ _ _ fact7 fact10 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.ArensSpace)))
theorem fact22 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) :=
  propLogic27 _ _ _ fact21 fact19 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact23 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.ArensSpace)))
theorem fact24 : TopologyByExample.DSpace TopologyByExample.ArensSpace :=
  propLogic8 _ _ _ fact10 fact23 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.ArensSpace)))
theorem fact25 : ¬(Finite TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact26 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact27 : T1Space TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact28 : TopologyByExample.TDSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ArensSpace)))
theorem fact29 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace) :=
  propLogic9 _ _ _ fact28 fact2 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ArensSpace)))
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
  propLogic7 _ _ _ fact30 fact31 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact33 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact34 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic88 _ _ _ fact33 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact35 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact36 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact37 : T2Space Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact38 : T1Space Bool :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact39 : T1Space (ℕ → Bool) :=
  propLogic34 _ _ fact38 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact40 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact41 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ fact40 fact35 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact42 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact43 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic34 _ _ fact43 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact45 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact46 : T2Space (ℕ → Bool) :=
  propLogic34 _ _ fact37 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact47 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact48 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
theorem fact49 : Finite Bool :=
  have h91 : Finite Bool := inferInstance
  let : Finite Bool := h91
  (by
    let X := Bool
    let h_finite := h91
    exact (inferInstance))
theorem fact50 : CompactSpace Bool :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact51 : CompactSpace (ℕ → Bool) :=
  propLogic34 _ _ fact50 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact52 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact53 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic34 _ _ fact52 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact54 : RegularSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact55 : RegularSpace (ℕ → Bool) :=
  propLogic34 _ _ fact54 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact56 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic89 _ _ fact50 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact57 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic8 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact58 : PrespectralSpace (ℕ → Bool) :=
  propLogic41 _ _ _ fact53 fact57 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact59 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact60 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact61 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
theorem fact62 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact63 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact64 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact65 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact66 : FirstCountableTopology (ℕ → Bool) :=
  propLogic34 _ _ fact65 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact67 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact68 : T0Space Bool :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact69 : T0Space (ℕ → Bool) :=
  propLogic34 _ _ fact68 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact70 : SecondCountableTopology (ℕ → Bool) :=
  propLogic34 _ _ fact64 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact71 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic13 _ _ _ _ fact69 fact70 fact60 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact72 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic9 _ _ _ fact40 fact35 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact73 : TopologyByExample.SoberSpace Bool :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact74 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic34 _ _ fact73 («conditional_rule.countable-power-sober» (X := (Bool)))
theorem fact75 : TopologyByExample.KCSpace Bool :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact76 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact77 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic34 _ _ fact76 («conditional_rule.countable-power-well-filtered» (X := (Bool)))
theorem fact78 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact79 : T2Space ℝ :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact80 : T1Space ℝ :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact81 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact82 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact83 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition84 : Nonempty ℝ := by
  have h154 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h154
theorem fact85 : ¬(Subsingleton ℝ) :=
  have _h155 : Nonempty ℝ := condition84
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact86 : ¬(DiscreteTopology ℝ) :=
  propLogic69 _ _ _ fact82 fact85 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact87 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic5 _ _ _ fact80 fact86 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact88 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h159 : Nonempty ℝ := condition84
  have _h160 : Nonempty ℝ := condition84
  propLogic81 _ _ fact87 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact89 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact88 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact90 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic29 _ _ fact89 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact91 : TopologyByExample.KCSpace ℝ :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact92 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact93 : ¬(IndiscreteTopology ℝ) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact94 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic26 _ _ _ fact82 fact93 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact95 : ¬(PrespectralSpace ℝ) :=
  propLogic7 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact96 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact97 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h177 : Nonempty ℝ := condition84
  have _h178 : Nonempty ℝ := condition84
  propLogic81 _ _ fact96 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact98 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact99 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact98 («conditional_rule.closed-extension-b-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact100 : BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact101 : TopologyByExample.TDSpace ℝ :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact102 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic9 _ _ _ fact101 fact87 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact103 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h191 : Nonempty ℝ := condition84
  have _h192 : Nonempty ℝ := condition84
  propLogic81 _ _ fact102 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact104 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact105 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact104 («conditional_rule.closed-extension-c-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact106 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition107 : Nonempty (CofiniteTopology ℝ) := by
  have h200 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h201 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h200
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h201
  have h202 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h200
    let h_uncountable := h201
    exact (inferInstance))
  let : Infinite ℝ := h202
  have h199 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h200
    let h_uncountable := h201
    let h_infinite := h202
    exact (inferInstance))
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition108 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h204 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h204
theorem fact109 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h203 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h205 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic62 _ _ _ _ _ fact106 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact110 : ¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact109 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact111 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact110 («conditional_rule.closed-extension-coherent» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact112 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h212 : Nonempty ℝ := condition84
  have _h213 : Nonempty ℝ := condition84
  propLogic81 _ _ fact92 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact113 : ¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact112 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact114 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact113 («conditional_rule.closed-extension-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact115 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h220 : Nonempty ℝ := condition84
  have _h221 : Nonempty ℝ := condition84
  propLogic81 _ _ fact95 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact116 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact115 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact117 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact116 («conditional_rule.closed-extension-compact-open-basis» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact118 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact119 : LocallyCompactSpace ℝ :=
  propLogic15 _ _ _ fact82 fact118 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact120 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact121 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact120 fact120 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact122 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact123 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact124 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact125 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact126 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact127 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact128 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact129 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact125 fact128 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact130 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ _ fact121 fact129 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact131 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic34 _ _ fact130 («conditional_rule.closed-extension-core-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact132 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact133 : ¬(Countable ℝ) :=
  propLogic69 _ _ _ fact132 fact85 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact134 : ¬(Countable (ℝ × ℝ)) :=
  have _h252 : Nonempty ℝ := condition84
  have _h253 : Nonempty ℝ := condition84
  propLogic81 _ _ fact133 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact135 : ¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact134 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact136 : ¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact135 («conditional_rule.closed-extension-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact137 : TopologyByExample.DSpace ℝ :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact138 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact137 fact137 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact139 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact140 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact141 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact142 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact143 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact140 fact142 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact144 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ _ fact138 fact143 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact145 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic34 _ _ fact144 («conditional_rule.closed-extension-d-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact146 : ¬(Finite ℝ) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact147 : ¬(Finite (ℝ × ℝ)) :=
  have _h277 : Nonempty ℝ := condition84
  have _h278 : Nonempty ℝ := condition84
  propLogic81 _ _ fact146 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact148 : ¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact147 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact149 : ¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact148 («conditional_rule.closed-extension-finite» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact150 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h286 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h287 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h286
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h287
  (by
    let X := ℝ
    let h_continuum := h286
    let h_uncountable := h287
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact151 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic18 _ _ fact150 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact152 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact151 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact153 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact152 («conditional_rule.closed-extension-first-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition154 : Nonempty (ℝ × ℝ) := by
  have h295 : Nonempty ℝ := condition84
  let : Nonempty ℝ := h295
  have h296 : Nonempty ℝ := condition84
  let : Nonempty ℝ := h296
  have h294 : Nonempty (ℝ × ℝ) := inferInstance
  exact h294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition155 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h297 : Nonempty (ℝ × ℝ) := condition154
  let : Nonempty (ℝ × ℝ) := h297
  have h293 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h293
theorem fact156 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h298 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition155
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact157 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact158 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h305 : Nonempty ℝ := condition84
  have _h306 : Nonempty ℝ := condition84
  propLogic81 _ _ fact157 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact159 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact158 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact160 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact159 («conditional_rule.closed-extension-noetherian» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact161 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic9 _ _ _ fact101 fact87 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact162 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h315 : Nonempty ℝ := condition84
  have _h316 : Nonempty ℝ := condition84
  propLogic84 _ _ _ fact161 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact163 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact162 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact164 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic37 _ _ _ fact163 («conditional_rule.closed-extension-scott» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact165 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact166 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h325 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic18 _ _ fact165 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact167 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact166 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact168 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact167 («conditional_rule.closed-extension-second-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact169 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact170 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact171 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h334 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h335 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic30 _ _ _ fact170 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact172 : ¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact171 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact173 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact172 («conditional_rule.closed-extension-sober» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact174 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic83 _ _ fact101 fact101 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact175 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact176 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact177 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact178 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ _ fact174 fact177 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact179 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic34 _ _ fact178 («conditional_rule.closed-extension-t-d» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact180 : T0Space ℝ :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact181 : T0Space (ℝ × ℝ) :=
  propLogic83 _ _ fact180 fact180 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact182 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact183 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact184 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact182 fact183 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact185 : T0Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ _ fact181 fact184 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact186 : T0Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic34 _ _ fact185 («conditional_rule.closed-extension-t0» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact187 : ¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h366 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition155
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact188 : ¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h369 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition155
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact189 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h374 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic36 _ _ _ _ _ fact169 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact190 : ¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact189 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact191 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic32 _ _ fact190 («conditional_rule.closed-extension-well-filtered» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact192 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h380 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition155
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact193 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact194 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact195 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h386 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h386
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact196 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact197 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact198 : TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact199 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h392 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h392
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact200 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact201 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact202 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact203 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact204 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h404 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h404
  have h405 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h404
    let h_countable_bounded := h405
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact205 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact206 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact207 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic27 _ _ _ fact203 fact206 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact208 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact209 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact210 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact211 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact212 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact213 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact214 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact215 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact216 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic53 _ _ _ fact215 fact211 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact217 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact218 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact219 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic47 _ _ _ fact215 fact193 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact220 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact221 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact222 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact223 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h437 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h437
  (by
    let X := ℕ
    let h_infinite := h437
    exact (inferInstance))
theorem fact224 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h439 : Countable ℕ := inferInstance
  let : Countable ℕ := h439
  have h440 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h440
  (by
    let X := ℕ
    let h_countable := h439
    let h_infinite := h440
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact225 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic42 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact226 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact227 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact228 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact229 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact230 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact231 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic44 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact232 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact233 : Countable (CofiniteTopology ℕ) :=
  have h455 : Countable ℕ := inferInstance
  let : Countable ℕ := h455
  (by
    let X := ℕ
    let h_countable := h455
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact234 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h457 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h457
  (by
    let X := ℕ
    let h_infinite := h457
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact235 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ _ fact233 fact227 fact234 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition236 : Nonempty (CofiniteTopology ℕ) := by
  have h460 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h460
  have h459 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h460
    exact (inferInstance))
  exact h459
theorem fact237 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h461 : Nonempty (CofiniteTopology ℕ) := condition236
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact238 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact239 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact240 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact241 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact242 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h472 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h472
  (by
    let X := ℕ
    let h_infinite := h472
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact243 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact244 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact245 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic44 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact246 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact247 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact248 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact249 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact250 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact251 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact252 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact253 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact254 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h490 : Countable ℕ := inferInstance
  let : Countable ℕ := h490
  (by
    let X := ℕ
    let h_countable := h490
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact255 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact256 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact257 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ _ fact257 fact226 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact259 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact260 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h501 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h501
  (by
    let X := ℕ
    let h_infinite := h501
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact261 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic26 _ _ _ fact223 fact251 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact262 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h505 : Nonempty (CofiniteTopology ℕ) := condition236
  propLogic64 _ _ _ _ _ _ fact240 fact254 fact227 fact234 fact249 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact263 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact264 : TopologyByExample.BSpace Bool :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact265 : BaireSpace Bool :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact266 : TopologyByExample.CSpace Bool :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact267 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact268 : PrespectralSpace Bool :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact269 : LocallyCompactSpace Bool :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact270 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact271 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact272 : TopologyByExample.TDSpace Bool :=
  propLogic47 _ _ _ fact68 fact263 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact273 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact274 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact275 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact276 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact277 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact278 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact279 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic53 _ _ _ fact276 fact278 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact280 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact274 fact279 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact281 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
theorem fact282 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic9 _ _ _ fact281 fact280 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact283 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact282 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
theorem fact284 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact285 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact286 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact287 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic8 _ _ _ fact273 fact286 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact288 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic8 _ _ _ fact285 fact287 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
theorem fact289 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact290 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
theorem fact291 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact292 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact293 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact294 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact295 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact296 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic26 _ _ _ fact293 fact295 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact297 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact289 fact296 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact298 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic8 _ _ _ fact287 fact286 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact299 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact300 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact301 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact277 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact302 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact303 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact304 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
theorem fact305 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic75 _ _ _ _ fact304 fact303 fact278 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact306 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic9 _ _ _ fact281 fact280 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact307 : T0Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact308 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
theorem fact309 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact310 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact311 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact312 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact313 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic7 _ _ _ fact311 fact312 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact314 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact315 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact316 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact317 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact318 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact319 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact320 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact321 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact322 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact323 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact324 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact325 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact326 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact327 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact328 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact329 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact330 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact331 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact332 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact333 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic46 _ _ _ fact329 fact332 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact334 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact335 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact334 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact336 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact337 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact335 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact338 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact339 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact340 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact341 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact342 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact334 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact343 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact344 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact345 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact346 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact347 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact334 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact348 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic9 _ _ _ fact338 fact346 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact349 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact350 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic15 _ _ _ fact344 fact347 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact351 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact352 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic53 _ _ _ fact351 fact345 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact353 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact352 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact354 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic47 _ _ _ fact351 fact334 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact355 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact356 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact357 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact358 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic46 _ _ _ fact351 fact357 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact359 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact360 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact361 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact362 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact363 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact364 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact365 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact366 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact367 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact368 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact369 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact370 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact371 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact372 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact373 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic15 _ _ _ fact367 fact370 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact374 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic15 _ _ _ fact361 fact368 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact375 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact376 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic47 _ _ _ fact375 fact359 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact377 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact378 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic2 _ _ fact377 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact379 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact380 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact374 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact381 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic46 _ _ _ fact375 fact379 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact382 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact383 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h676 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h675 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact382 h676
    exact h675
theorem fact384 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact385 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact386 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact385 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact387 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact388 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOne) :=
  propLogic5 _ _ _ fact384 fact387 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact389 : TopologyByExample.TDSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOne)))
theorem fact390 : ¬(TopologyByExample.CSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact389 fact388 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact391 : ¬(TopologyByExample.BSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOne)))
theorem fact392 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact393 : BaireSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OmegaOne)))
theorem fact394 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact395 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne)))
theorem fact396 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact397 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic15 _ _ _ fact392 fact384 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact398 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact399 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic92 _ _ _ _ fact383 fact397 fact398 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact400 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact383 fact398 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact401 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact400 fact398 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact402 : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogic41 _ _ _ fact399 fact401 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
theorem fact403 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact404 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact405 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact406 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact407 : TopologyByExample.DSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OmegaOne)))
theorem fact408 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact409 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact410 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact411 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact389 fact388 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact412 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact413 : TopologyByExample.SoberSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OmegaOne)))
theorem fact414 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact415 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact394 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.OmegaOne)))
theorem fact416 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
theorem fact417 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact418 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
theorem fact419 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact417 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact420 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
theorem fact421 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact422 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact423 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact424 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact425 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact426 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
theorem fact427 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
theorem fact428 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
theorem fact429 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact430 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic9 _ _ _ fact420 fact428 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact431 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
theorem fact432 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
theorem fact433 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic76 _ _ _ _ fact432 fact420 fact426 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact434 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic53 _ _ _ fact432 fact427 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact435 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic1 _ _ fact434 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact436 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
theorem fact437 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic2 _ _ fact436 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact438 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic2 _ _ fact437 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact439 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic46 _ _ _ fact432 fact438 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact440 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact441 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact442 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic5 _ _ _ fact141 fact441 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact443 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h763 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h764 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact442 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact444 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact443 («conditional_rule.open-extension-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact445 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact446 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact445 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact447 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h771 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h772 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact446 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact448 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact447 («conditional_rule.open-extension-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact449 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h777 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h778 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic56 _ _ _ _ _ _ _ fact237 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact450 : ¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact449 («conditional_rule.open-extension-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact451 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h783 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h784 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact445 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact452 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact451 («conditional_rule.open-extension-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact453 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h789 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h790 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic62 _ _ _ _ _ fact106 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact454 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact453 («conditional_rule.open-extension-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact455 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact456 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h795 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h796 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact455 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact457 : ¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact456 («conditional_rule.open-extension-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact458 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact228 fact142 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact459 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic34 _ _ fact458 («conditional_rule.open-extension-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact460 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact461 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h807 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h808 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact460 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact462 : ¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact461 («conditional_rule.open-extension-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact463 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact464 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact465 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact255 fact464 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact466 : FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic34 _ _ fact465 («conditional_rule.open-extension-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition467 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h819 : Nonempty (CofiniteTopology ℕ) := condition236
  let : Nonempty (CofiniteTopology ℕ) := h819
  have h820 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h820
  have h818 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h818
theorem fact468 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h821 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition467
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact469 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact470 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h825 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h826 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact469 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact471 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact470 («conditional_rule.open-extension-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact472 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact473 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h831 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h832 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic61 _ _ _ _ _ fact472 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact474 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact473 («conditional_rule.open-extension-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact475 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact254 fact463 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact476 : SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic34 _ _ fact475 («conditional_rule.open-extension-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact477 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h841 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h842 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic30 _ _ _ fact230 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact478 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact477 («conditional_rule.open-extension-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact479 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact257 fact176 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact480 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic34 _ _ fact479 («conditional_rule.open-extension-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact481 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact259 fact183 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact482 : T0Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic34 _ _ fact481 («conditional_rule.open-extension-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact483 : ¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h854 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition467
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact484 : ¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h857 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition467
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact485 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h861 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h862 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic36 _ _ _ _ _ fact229 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact486 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic32 _ _ fact485 («conditional_rule.open-extension-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact487 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h866 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition467
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact488 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact489 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h872 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h871 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact488 h872
    exact h871
theorem fact490 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact491 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic8 _ _ _ fact489 fact490 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact492 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic8 _ _ _ fact491 fact490 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact493 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact494 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact495 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact496 : T0Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact495 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact497 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact498 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact497 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition499 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h885 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h885
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition500 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h887 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h887
theorem fact501 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h886 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h888 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic30 _ _ _ fact498 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact502 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact503 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact502 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact504 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h893 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h894 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic30 _ _ _ fact503 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact505 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact506 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h897 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h898 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic56 _ _ _ _ _ _ _ fact505 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact507 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h901 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h902 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic30 _ _ _ fact502 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact508 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact509 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact510 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact508 fact509 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact511 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact512 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact508 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact513 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact514 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact512 fact513 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact515 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact516 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact517 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact518 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact515 fact517 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact519 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact515 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact520 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact519 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact521 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact522 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact523 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact524 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact520 fact523 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact525 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact526 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact527 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact525 fact526 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact528 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h933 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic18 _ _ fact497 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact529 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact519 fact522 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact530 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact497 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact531 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h940 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic18 _ _ fact530 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact532 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact533 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h943 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h944 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic35 _ _ _ fact532 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact534 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact535 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact536 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact537 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact535 fact536 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition538 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h952 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h953 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h952
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h953
  have h951 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h952
    let h_nonempty := h953
    exact (inferInstance))
  exact h951
theorem fact539 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h954 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact442 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact540 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h958 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h959 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact446 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact541 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact542 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact543 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h964 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h965 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic59 _ _ _ _ _ _ _ fact195 fact127 fact542 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact544 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h968 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h969 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact445 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact545 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h972 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h973 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic62 _ _ _ _ _ fact106 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact546 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact547 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact199 fact546 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact548 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact200 fact126 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact549 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact209 fact128 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact550 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h982 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h983 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact455 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact551 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h986 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h987 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic30 _ _ _ fact211 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact552 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h990 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h991 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact460 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact553 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact214 fact464 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact554 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact555 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h998 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h999 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic85 _ _ _ fact554 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact556 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact208 fact127 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact557 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1004 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1005 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact469 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact558 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1008 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic61 _ _ _ _ _ fact472 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact559 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1012 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic18 _ _ fact205 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact560 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1015 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1016 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic30 _ _ _ fact218 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact561 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact219 fact176 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact562 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact215 fact183 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact563 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1023 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1024 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic30 _ _ _ fact220 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact564 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact554 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact565 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1029 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1030 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact564 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact566 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1033 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1034 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic36 _ _ _ _ _ fact216 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact567 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1037 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1038 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact440 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact568 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact569 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact568 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition570 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1044 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1044
theorem fact571 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1043 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1045 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact569 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact572 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact573 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact574 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1050 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1051 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact573 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact575 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact576 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact577 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact578 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact579 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact580 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h1060 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1061 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic59 _ _ _ _ _ _ _ fact195 fact577 fact579 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact581 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1064 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1065 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact572 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact582 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact197 fact575 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact583 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic0 _ _ fact582 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact584 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact585 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact199 fact584 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact586 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact200 fact576 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact587 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact588 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact209 fact587 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact589 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1082 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1083 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact210 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact590 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1086 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1087 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact211 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact591 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1090 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1091 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact213 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact592 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1094 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  propLogic18 _ _ fact568 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact593 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1097 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1098 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic57 _ _ _ fact217 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact594 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact208 fact577 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact595 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1103 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1104 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic36 _ _ _ _ _ fact212 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact596 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1107 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic18 _ _ fact205 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact597 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1110 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1111 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact218 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact598 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact599 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1114 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1115 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact598 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact600 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact601 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact215 fact600 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact602 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1120 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1121 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact220 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact603 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1124 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1125 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact221 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact604 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1128 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1129 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic36 _ _ _ _ _ fact216 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact605 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1132 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition538
  have _h1133 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact222 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition606 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1137 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1137
theorem fact607 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1136 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1138 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic30 _ _ _ fact226 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact608 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1141 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1142 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic30 _ _ _ fact232 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact609 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1145 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1146 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic56 _ _ _ _ _ _ _ fact237 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact610 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1149 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1150 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic30 _ _ _ fact231 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact611 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact238 fact338 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact612 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic0 _ _ fact611 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact613 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact240 fact340 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact614 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact241 fact341 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact615 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact248 fact343 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact616 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact233 fact344 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact617 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1165 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1166 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic35 _ _ _ fact345 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact618 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact255 fact347 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact619 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact247 fact342 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact620 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1173 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1174 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic36 _ _ _ _ _ fact258 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact621 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact254 fact350 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact622 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1179 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1180 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic30 _ _ _ fact230 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact623 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact257 fact354 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact624 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact259 fact351 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact625 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1187 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1188 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic36 _ _ _ _ _ fact229 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact626 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1191 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1192 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact442 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact627 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1195 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1196 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact446 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact628 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact629 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1199 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1200 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic59 _ _ _ _ _ _ _ fact628 fact127 fact542 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact630 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1203 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1204 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact445 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact631 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact632 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact631 fact546 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact633 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact123 fact126 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact634 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1212 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact455 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact635 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1216 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact460 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact636 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1220 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1221 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic85 _ _ _ fact554 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact637 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact124 fact127 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact638 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1226 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1227 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact469 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact639 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1230 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic61 _ _ _ _ _ fact472 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact640 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic8 _ _ _ fact139 fact141 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact641 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1236 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1237 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact564 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact642 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1240 : Nonempty (CofiniteTopology ℝ) := condition107
  have _h1241 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic35 _ _ _ fact440 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition643 : Nonempty ℕ := by
  have h1245 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1245
  have h1244 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1245
    exact (inferInstance))
  exact h1244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition644 : Nonempty (ℕ → Bool) := by
  have h1247 : Nonempty (ℕ → Bool) := inferInstance
  exact h1247
theorem fact645 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have _h1246 : Nonempty ℕ := condition643
  have _h1248 : Nonempty (ℕ → Bool) := condition644
  propLogic35 _ _ _ fact35 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact646 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1251 : Nonempty ℕ := condition643
  have _h1252 : Nonempty (ℕ → Bool) := condition644
  propLogic35 _ _ _ fact42 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact647 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact648 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact647 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact649 : BaireSpace ℕ :=
  propLogic0 _ _ fact648 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact650 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have _h1260 : Nonempty ℕ := condition643
  have _h1261 : Nonempty (ℕ → Bool) := condition644
  propLogic59 _ _ _ _ _ _ _ fact649 fact57 fact77 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact651 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1264 : Nonempty ℕ := condition643
  have _h1265 : Nonempty (ℕ → Bool) := condition644
  propLogic35 _ _ _ fact41 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact652 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact647 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact653 : T2Space ℕ :=
  propLogic3 _ _ fact652 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact654 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact653 fact46 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact655 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic0 _ _ fact654 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
theorem fact656 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic0 _ _ fact655 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
theorem fact657 : ¬(Finite ℕ) :=
  have h1280 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1280
  (by
    let X := ℕ
    let h_infinite := h1280
    exact (Infinite.not_finite))
theorem fact658 : ¬(CompactSpace ℕ) :=
  propLogic7 _ _ _ fact647 fact657 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact659 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1282 : Nonempty ℕ := condition643
  have _h1283 : Nonempty (ℕ → Bool) := condition644
  propLogic30 _ _ _ fact658 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact660 : ZeroDimensionalSpace ℕ :=
  propLogic3 _ _ fact647 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact661 : LocallyConnectedSpace ℕ :=
  propLogic3 _ _ fact647 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact662 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact663 : LocallyCompactSpace ℕ :=
  propLogic47 _ _ _ fact661 fact662 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact664 : PrespectralSpace ℕ :=
  propLogic41 _ _ _ fact660 fact663 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact665 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact664 fact58 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact666 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic0 _ _ fact663 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact667 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact666 fact59 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact668 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have _h1300 : Nonempty ℕ := condition643
  have _h1301 : Nonempty (ℕ → Bool) := condition644
  propLogic35 _ _ _ fact60 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact669 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact670 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact669 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact671 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact670 fact66 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact672 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact663 fact57 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact673 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1312 : Nonempty ℕ := condition643
  have _h1313 : Nonempty (ℕ → Bool) := condition644
  propLogic35 _ _ _ fact71 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact674 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have _h1316 : Nonempty ℕ := condition643
  have _h1317 : Nonempty (ℕ → Bool) := condition644
  propLogic61 _ _ _ _ _ fact72 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact675 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact669 fact70 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact676 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact647 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact677 : T0Space ℕ :=
  propLogic3 _ _ fact676 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact678 : AlexandrovDiscrete ℕ :=
  propLogic8 _ _ _ fact661 fact660 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact679 : TopologyByExample.TDSpace ℕ :=
  propLogic47 _ _ _ fact677 fact678 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact680 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact679 fact40 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact681 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic8 _ _ _ fact677 fact69 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition682 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h1335 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1335
  have h1336 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1335
    exact (inferInstance))
  let : Nonempty Bool := h1336
  have h1334 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h1335
    let h_nonempty := h1336
    exact (inferInstance))
  exact h1334
theorem fact683 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1337 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1338 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact498 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact684 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1341 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1342 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact503 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact685 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1345 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1346 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact502 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact686 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact687 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1349 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1350 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic39 _ _ _ _ _ fact686 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact688 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h1356 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1356
  have h1357 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1356
    exact (inferInstance))
  let : Nonempty Bool := h1357
  (by
    let I := Bool
    let h_nontrivial := h1356
    let h_nonempty := h1357
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact689 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact688 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact690 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact689 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact691 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1360 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic40 _ _ _ fact690 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact692 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact693 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1364 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic40 _ _ _ fact692 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact694 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact695 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact694 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact696 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact695 fact520 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact697 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact698 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact699 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact688 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact700 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic42 _ _ _ fact698 fact699 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact701 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1380 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1381 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic40 _ _ _ fact700 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact702 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact703 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact704 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact705 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact703 fact704 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact706 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact707 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1391 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1392 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact706 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact708 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1395 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  propLogic18 _ _ fact497 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact686 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact710 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1400 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1401 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic40 _ _ _ fact709 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact711 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact712 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1404 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1405 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic43 _ _ _ _ _ fact711 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact713 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1408 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  propLogic18 _ _ fact530 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact714 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact715 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact714 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact716 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1413 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1414 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact715 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact717 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic0 _ _ fact702 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact718 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact717 fact535 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact719 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1421 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition682
  have _h1422 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic43 _ _ _ _ _ fact714 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact720 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1425 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1426 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact569 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact721 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1429 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1430 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact573 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact722 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1433 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1434 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic56 _ _ _ _ _ _ _ fact336 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact723 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1437 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1438 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact572 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact724 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact338 fact575 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact725 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact726 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact340 fact584 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact727 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact341 fact576 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact728 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact343 fact587 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact729 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact730 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1451 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1452 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact729 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact731 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1455 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1456 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact345 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact732 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1459 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1460 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact346 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact733 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1463 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic18 _ _ fact568 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact734 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1466 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1467 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic57 _ _ _ fact348 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact735 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact342 fact577 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact736 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact737 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1472 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1473 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic61 _ _ _ _ _ fact736 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact738 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact568 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact739 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1478 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic18 _ _ fact738 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact740 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1481 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1482 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact353 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact741 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1485 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1486 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic35 _ _ _ fact598 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact742 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic8 _ _ _ fact351 fact600 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact743 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1491 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1492 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact355 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact744 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1495 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1496 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact356 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact745 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1499 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1500 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic36 _ _ _ _ _ fact352 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact746 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1503 : Nonempty TopologyByExample.NatUpperSpace := condition606
  have _h1504 : Nonempty TopologyByExample.SpecRealSpace := condition570
  propLogic30 _ _ _ fact358 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition747 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1507 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1507
theorem fact748 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1508 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1509 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact498 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact749 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1512 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1513 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact503 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact750 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1516 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1517 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic70 _ _ _ _ _ _ _ fact505 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact751 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1520 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1521 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact502 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact752 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact753 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1524 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1525 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic39 _ _ _ _ _ fact752 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact754 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact755 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact754 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact756 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact755 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact757 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact756 fact515 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact758 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact754 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact759 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact758 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact760 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact759 fact520 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact761 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact762 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact761 fact525 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact763 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact764 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact763 fact704 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact765 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1544 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1545 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact706 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact766 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1548 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  propLogic18 _ _ fact497 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact767 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact714 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact768 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1553 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1554 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic71 _ _ _ fact767 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact769 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact758 fact519 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact770 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact752 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact771 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1561 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1562 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic40 _ _ _ fact770 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact772 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1565 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1566 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic43 _ _ _ _ _ fact711 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact773 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1569 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  propLogic18 _ _ fact530 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact774 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1572 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1573 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact715 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact775 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact776 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact775 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact777 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic47 _ _ _ fact776 fact754 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact778 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact779 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact777 fact778 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact780 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact776 fact535 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact781 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact782 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact783 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact782 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact784 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic58 _ _ _ _ fact761 fact781 fact783 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact785 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1590 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1591 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic40 _ _ _ fact784 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact786 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact505 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact787 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic58 _ _ _ _ fact512 fact525 fact786 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact788 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1598 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1599 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact787 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact789 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1602 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1603 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic43 _ _ _ _ _ fact714 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact790 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact787 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact791 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic46 _ _ _ fact535 fact790 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact792 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1610 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1611 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact791 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact793 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact794 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact795 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact796 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic8 _ _ _ fact794 fact795 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact797 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact796 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact798 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact755 fact797 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact799 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact775 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact800 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact801 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact800 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact802 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact803 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic8 _ _ _ fact801 fact802 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact804 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact800 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact805 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact804 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact806 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact805 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition807 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1643 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1643
  have h1644 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1643
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1644
  have h1642 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1643
    let h_infinite := h1644
    exact (inferInstance))
  exact h1642
theorem fact808 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1641 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1645 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic59 _ _ _ _ _ _ _ fact799 fact803 fact806 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact809 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact755 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact810 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact797 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact811 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact809 fact810 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact812 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1654 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1655 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic54 _ _ _ _ _ fact752 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact813 : ¬(Finite (WithDiscreteTopology ℝ)) :=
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
theorem fact814 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact793 fact813 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact815 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1663 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1664 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic35 _ _ _ fact814 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact816 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact797 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact817 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact756 fact816 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact818 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact803 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact819 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact759 fact818 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact820 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1676 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1676
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1676
    exact (not_countable))
theorem fact821 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1677 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1678 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic35 _ _ _ fact820 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact822 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact804 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact823 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact822 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact824 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact763 fact823 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact825 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1687 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1688 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic35 _ _ _ fact813 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact826 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact754 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact827 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact800 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact828 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact826 fact827 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact829 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact752 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact830 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1699 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1700 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic57 _ _ _ fact829 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact831 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact758 fact803 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact832 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact814 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact833 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1707 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1708 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic35 _ _ _ fact832 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact834 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic15 _ _ _ fact811 fact824 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact835 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact836 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact835 fact820 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact837 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1717 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  propLogic18 _ _ fact836 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact838 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic12 _ _ _ fact775 fact776 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact839 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact804 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact840 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact838 fact839 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact841 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact835 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact842 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact776 fact841 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact843 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1730 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1731 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic30 _ _ _ fact784 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact844 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact845 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1736 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1737 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic30 _ _ _ fact844 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact846 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact847 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact846 fact806 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact848 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact849 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact848 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact850 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic26 _ _ _ fact849 fact783 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact851 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1748 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h1749 : Nonempty (WithDiscreteTopology ℝ) := condition807
  propLogic30 _ _ _ fact850 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact852 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition853 : Nonempty TopologyByExample.RealScottSpace := by
  have h1752 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1752
theorem fact854 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1753 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1754 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic93 _ _ _ _ _ _ _ fact852 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact855 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1757 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1758 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic67 _ _ _ _ _ fact106 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact856 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact857 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact856 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact858 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact857 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact859 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic41 _ _ _ fact858 fact128 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact860 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact861 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1767 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1768 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic40 _ _ _ fact860 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact862 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact863 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact862 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact864 : FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic41 _ _ _ fact863 fact464 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact865 : ¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1775 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1776 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic71 _ _ _ fact554 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact866 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic41 _ _ _ fact857 fact127 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact867 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact868 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic53 _ _ _ fact867 fact860 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact869 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact868 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact870 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1785 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1786 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic40 _ _ _ fact869 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact871 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact872 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1789 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1790 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic40 _ _ _ fact871 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact873 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic41 _ _ _ fact867 fact183 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact874 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic2 _ _ fact860 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact875 : ¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1797 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1798 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic40 _ _ _ fact874 («conditional_rule.product-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact876 : ¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1801 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1802 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic38 _ _ _ fact564 («conditional_rule.product-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact877 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1805 : Nonempty TopologyByExample.RealScottSpace := condition853
  have _h1806 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition108
  propLogic72 _ _ _ _ _ fact868 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition878 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1809 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1809
theorem fact879 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1810 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1811 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact498 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact880 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1814 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1815 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact503 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact881 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1818 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1819 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic70 _ _ _ _ _ _ _ fact505 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact882 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1822 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1823 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact502 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact883 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact884 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1826 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1827 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic39 _ _ _ _ _ fact883 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact885 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact886 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact885 fact512 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact887 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact888 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact887 fact515 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact889 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact887 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact890 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact889 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact891 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact890 fact520 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact892 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact893 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact894 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic41 _ _ _ fact892 fact893 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact895 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact894 fact525 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact896 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact897 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact898 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact897 fact704 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact899 : ¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1848 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1849 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact706 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact900 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1852 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  propLogic18 _ _ fact497 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact901 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1855 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1856 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic71 _ _ _ fact767 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact902 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact889 fact519 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact903 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact883 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact904 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1863 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1864 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic40 _ _ _ fact903 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact905 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1867 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1868 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic43 _ _ _ _ _ fact711 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact906 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1871 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  propLogic18 _ _ fact530 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact907 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1874 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1875 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact715 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact908 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact909 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact908 fact778 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact910 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact911 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact910 fact535 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact912 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic41 _ _ _ fact896 fact534 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact913 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1888 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1889 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact787 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact914 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1892 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1893 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic43 _ _ _ _ _ fact714 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact915 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1896 : Nonempty TopologyByExample.TwoLimitSequence := condition878
  have _h1897 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  propLogic38 _ _ _ fact791 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact916 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
theorem fact917 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
theorem fact918 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
theorem fact919 : ¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact918 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact920 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
theorem fact921 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
theorem fact922 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic53 _ _ _ fact920 fact921 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact923 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact922 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact924 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact925 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact924 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
theorem fact926 : ¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact925 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact927 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1917 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1918 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic56 _ _ _ _ _ _ _ fact237 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact928 : ¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact927 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact929 : ¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact924 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact930 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact920 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
theorem fact931 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact930 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
theorem fact932 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact238 fact509 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact933 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact934 : TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic33 _ _ _ fact931 fact933 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact935 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
theorem fact936 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact935 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact937 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
theorem fact938 : ¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact937 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact939 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact940 : ¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact941 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact920 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
theorem fact942 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic27 _ _ _ fact941 fact923 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact943 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact942 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact944 : T1Space TopologyByExample.KTopology :=
  propLogic0 _ _ fact920 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
theorem fact945 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
theorem fact946 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic44 _ _ _ fact944 fact945 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
theorem fact947 : ¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact946 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact948 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
theorem fact949 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact950 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact228 fact949 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact951 : TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic33 _ _ _ fact948 fact950 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact952 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact953 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h1964 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h1963 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic69 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact952 fact916 h1964
  exact h1963
theorem fact954 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic5 _ _ _ fact944 fact953 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
theorem fact955 : ¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact954 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact956 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
theorem fact957 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
theorem fact958 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ _ fact526 fact521 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact959 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact958 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact960 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact255 fact959 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact961 : FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic33 _ _ _ fact957 fact960 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact962 : ¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact923 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact963 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic2 _ _ fact937 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
theorem fact964 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact963 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact965 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
theorem fact966 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic9 _ _ _ fact965 fact918 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
theorem fact967 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact966 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact968 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact254 fact958 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact969 : SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic33 _ _ _ fact956 fact968 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact970 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1995 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h1996 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic30 _ _ _ fact230 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact971 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact970 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact972 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2001 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h2002 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic35 _ _ _ fact532 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact973 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact972 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact974 : T0Space TopologyByExample.KTopology :=
  propLogic0 _ _ fact944 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
theorem fact975 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic8 _ _ _ fact259 fact536 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact976 : T0Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic33 _ _ _ fact974 fact975 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact977 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2013 : Nonempty (CofiniteTopology ℕ) := condition236
  have _h2014 : Nonempty TopologyByExample.NatTopScottSpace := condition500
  propLogic36 _ _ _ _ _ fact229 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact978 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact977 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact979 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact980 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact981 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic27 _ _ _ fact979 fact980 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact982 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic35 _ _ _ fact981 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact983 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact984 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact985 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic35 _ _ _ fact984 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact986 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact987 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact988 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact989 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact987 fact988 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact990 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic35 _ _ _ fact983 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact991 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact992 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact993 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact994 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact993 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact995 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact996 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact997 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact996 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact998 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact999 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1000 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact997 fact999 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1001 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1002 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1003 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact999 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1004 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact1003 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1005 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1002 fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1006 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact993 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1007 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1006 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1008 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact995 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1009 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact1010 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact1009 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1011 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1008 fact1010 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1012 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1013 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact991 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1014 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1015 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact1012 fact1014 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1016 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic69 _ _ _ fact997 fact1015 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1017 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1016 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1018 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1001 fact1003 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1019 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact993 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1020 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1019 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1021 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact996 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1022 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1023 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic15 _ _ _ fact1021 fact1022 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1024 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact1025 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1023 fact1024 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1026 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1027 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic15 _ _ _ fact1026 fact1008 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1028 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1027 fact1009 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1029 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic35 _ _ _ fact980 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1030 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact986 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1031 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1030 fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1032 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1033 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact1032 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1034 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact1012 fact1033 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1035 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic42 _ _ _ fact986 fact1034 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1036 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1037 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1038 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic15 _ _ _ fact1012 fact1026 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1039 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic44 _ _ _ fact1038 fact1013 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1040 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic53 _ _ _ fact1037 fact1039 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1041 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1040 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1042 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1015 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1043 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic27 _ _ _ fact536 fact532 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1044 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact1043 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1045 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2122 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h2123 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic30 _ _ _ fact503 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1046 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1045 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1047 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1046 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1048 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2130 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h2131 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic30 _ _ _ fact502 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1049 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1048 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1050 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1049 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1051 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2138 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1052 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2140 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2140
theorem fact1053 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2139 : Nonempty TopologyByExample.KhalimskyLine := condition1051
  have _h2141 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1052
  propLogic62 _ _ _ _ _ fact362 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1054 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic40 _ _ _ fact1053 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1055 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1054 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1056 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2148 : Nonempty TopologyByExample.KhalimskyLine := condition1051
  have _h2149 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1052
  propLogic30 _ _ _ fact993 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1057 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic40 _ _ _ fact1056 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1058 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1057 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1059 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1002 fact366 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1060 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact520 fact343 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1061 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1059 fact1060 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1062 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact523 fact1061 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1063 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1026 fact367 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1064 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact525 fact344 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1065 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1063 fact1064 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1066 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact526 fact1065 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1067 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h2173 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic35 _ _ _ fact345 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1068 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1067 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1069 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1068 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1070 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1071 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact1070 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1072 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2182 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic18 _ _ fact497 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1073 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1072 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1074 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1073 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1075 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1001 fact365 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1076 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact519 fact342 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1077 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1075 fact1076 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1078 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact522 fact1077 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2197 : Nonempty TopologyByExample.KhalimskyLine := condition1051
  have _h2198 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1052
  propLogic30 _ _ _ fact1019 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1080 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic40 _ _ _ fact1079 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1080 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1082 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2205 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h2206 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic36 _ _ _ _ _ fact711 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1083 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1082 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1083 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1085 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2213 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic18 _ _ fact530 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1086 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1085 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1087 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1086 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1088 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h2221 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic30 _ _ _ fact715 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1089 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1088 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1090 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1089 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1091 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact532 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1092 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1030 fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1093 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic8 _ _ _ fact535 fact351 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1094 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic55 _ _ _ fact1092 fact1093 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1095 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact536 fact1094 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1096 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2238 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition499
  have _h2239 : Nonempty TopologyByExample.NatUpperSpace := condition606
  propLogic36 _ _ _ _ _ fact714 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1097 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic38 _ _ _ fact1096 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1098 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1097 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1099 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1100 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1099 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1101 : TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1100 fact360 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1102 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact335 fact1101 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1103 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact336 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1104 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1100 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1105 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1104 fact361 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1106 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact337 fact1105 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1107 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h2261 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2262 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2261
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2262
  have h2260 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2261
    let h_nonempty := h2262
    exact (inferInstance))
  exact h2260
theorem fact1108 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2263 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition1107
  have _h2264 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1052
  propLogic62 _ _ _ _ _ fact362 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1109 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic31 _ _ _ fact1108 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1110 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2270 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2270
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1111 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1110 fact363 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1112 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact340 fact1111 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1113 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1100 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1114 : PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1113 fact364 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1115 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact341 fact1114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1116 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1099 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1117 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1116 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1118 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1117 fact366 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1119 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact343 fact1118 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1120 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact345 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1121 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2293 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h2293
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h2293
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact1122 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1121 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1123 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1122 fact370 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1124 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact347 fact1123 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1125 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1116 fact365 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1126 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact342 fact1125 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1127 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact1128 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2303 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition1107
  have _h2304 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1052
  propLogic36 _ _ _ _ _ fact1127 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic31 _ _ _ fact1128 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1130 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1121 fact373 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1131 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact350 fact1130 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1132 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact353 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1133 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1134 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic8 _ _ _ fact1133 fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1135 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic33 _ _ _ fact351 fact1134 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1136 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact352 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1137 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic33 _ _ _ fact121 fact760 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1138 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic33 _ _ _ fact138 fact764 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1139 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic33 _ _ _ fact174 fact779 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1140 : T0Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic33 _ _ _ fact181 fact780 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1141 : ¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact785 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1142 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic31 _ _ _ fact812 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1143 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic38 _ _ _ fact1142 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1144 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic40 _ _ _ fact860 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1145 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic33 _ _ _ fact1010 fact828 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1146 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact863 fact1145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1147 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1148 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic33 _ _ _ fact1024 fact834 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1149 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1147 fact1148 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1150 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic31 _ _ _ fact837 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1151 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic38 _ _ _ fact1150 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1152 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic40 _ _ _ fact869 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1153 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic33 _ _ _ fact979 fact842 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1154 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact867 fact1153 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1155 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic40 _ _ _ fact868 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact1156 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1157 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic16 _ _ _ _ fact867 fact862 fact1156 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1158 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1159 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1160 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1159 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1161 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1160 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1162 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact852 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1163 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic35 _ _ _ fact983 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1164 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1165 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1166 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1164 fact1165 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1167 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1168 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1167 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1169 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1159 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1170 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact858 fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1171 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact860 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1172 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact863 fact1010 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1173 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact857 fact1003 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1174 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact1147 fact1024 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1175 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact862 fact1009 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1176 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact869 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1177 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact871 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1178 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic74 _ _ _ fact867 fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1179 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact868 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1180 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1181 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1182 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact1181 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1183 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1184 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic15 _ _ _ fact1181 fact1183 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1185 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact1184 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1186 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2406 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2406
theorem fact1187 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2405 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h2407 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1186
  propLogic59 _ _ _ _ _ _ _ fact799 fact1182 fact1185 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1188 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic55 _ _ _ fact1180 fact1187 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1189 : BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic74 _ _ _ fact989 fact1188 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1190 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2414 : Nonempty TopologyByExample.PosetTwoZeros := condition747
  have _h2415 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1186
  propLogic54 _ _ _ _ _ fact752 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1191 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic38 _ _ _ fact1190 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1192 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic35 _ _ _ fact1191 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1193 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1194 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic40 _ _ _ fact1193 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1195 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic35 _ _ _ fact1194 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1196 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1197 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1196 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1198 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1199 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1198 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1200 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact826 fact1199 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1201 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic55 _ _ _ fact1197 fact1200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1202 : FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic74 _ _ _ fact1011 fact1201 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1203 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1204 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact809 fact1181 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1205 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact763 fact1183 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1206 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic15 _ _ _ fact1204 fact1205 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1207 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic55 _ _ _ fact1203 fact1206 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1208 : TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic74 _ _ _ fact1025 fact1207 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1209 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1210 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic15 _ _ _ fact1209 fact1197 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1211 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic15 _ _ _ fact761 fact826 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1212 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact1211 fact1198 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1213 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic55 _ _ _ fact1210 fact1212 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1214 : SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic74 _ _ _ fact1028 fact1213 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1215 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1216 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic53 _ _ _ fact1215 fact1193 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1217 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1216 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1218 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic40 _ _ _ fact1217 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1219 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic35 _ _ _ fact1218 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1220 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1221 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact776 fact1220 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1222 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic55 _ _ _ fact1215 fact1221 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1223 : T0Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic74 _ _ _ fact1031 fact1222 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1224 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic40 _ _ _ fact1216 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1225 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic35 _ _ _ fact1224 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1226 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact653 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact1227 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic52 _ _ _ _ fact1226 fact666 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact1228 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic80 _ _ _ fact1227 fact666 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1229 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1230 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1229 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1231 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1230 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1232 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic74 _ _ _ fact1228 fact1231 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1233 : TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic74 _ _ _ fact1232 fact520 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1234 : TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic74 _ _ _ fact1233 fact759 («conditional_rule.sum-core-compact» (X := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1235 : Countable ℕ :=
  have h2493 : Countable ℕ := inferInstance
  let : Countable ℕ := h2493
  (by
    let X := ℕ
    let h_countable := h2493
    exact (inferInstance))
theorem fact1236 : Countable (OnePoint ℕ) :=
  propLogic21 _ _ fact1235 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact1237 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic80 _ _ _ fact1236 fact1235 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1238 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1239 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic74 _ _ _ fact1237 fact1238 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1240 : Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic74 _ _ _ fact1239 fact525 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1241 : Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic74 _ _ _ fact1240 fact761 («conditional_rule.sum-countable» (X := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1242 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1243 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1244 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic86 _ _ _ _ fact1238 fact1229 fact1243 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1245 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic35 _ _ _ fact1244 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1246 : ¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic30 _ _ _ fact1245 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1247 : ¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic30 _ _ _ fact1246 («conditional_rule.sum-d-space» (X := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1248 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1243 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1249 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ fact1229 fact1248 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1250 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic35 _ _ _ fact1249 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1251 : ¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic30 _ _ _ fact1250 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1252 : ¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic30 _ _ _ fact1251 («conditional_rule.sum-t-d» (X := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1253 : T0Space (OnePoint ℕ) :=
  propLogic21 _ _ fact677 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact1254 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic80 _ _ _ fact1253 fact677 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1255 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1256 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic74 _ _ _ fact1254 fact1255 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1257 : T0Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic74 _ _ _ fact1256 fact535 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1258 : T0Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic74 _ _ _ fact1257 fact776 («conditional_rule.sum-t0» (X := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1259 : ¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic35 _ _ _ fact784 («conditional_rule.sum-t1» (X := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1260 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic40 _ _ _ fact981 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1261 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic40 _ _ _ fact984 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1262 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact988 fact1180 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1263 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic40 _ _ _ fact983 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1264 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1265 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1264 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1266 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact1165 fact1265 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1267 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact998 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1268 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1264 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1269 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact1267 fact1268 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1270 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1264 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1271 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact999 fact1270 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1272 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1196 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1273 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact1272 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1274 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact1004 fact1273 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1275 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1193 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1276 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1277 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1276 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1278 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact1010 fact1197 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1279 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic9 _ _ _ fact1264 fact1276 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1280 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1279 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1281 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact1003 fact1272 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1282 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact1024 fact1203 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1283 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact1009 fact1210 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1284 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1217 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1285 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic40 _ _ _ fact980 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1286 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic55 _ _ _ fact979 fact1215 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1287 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1288 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1287 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1289 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact1287 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1290 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1289 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1291 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1216 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1292 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact1289 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1293 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic46 _ _ _ fact1215 fact1292 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1294 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic38 _ _ _ fact1293 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1295 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic33 _ _ _ fact988 fact1188 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1296 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1191 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1297 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1298 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1299 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic8 _ _ _ fact1297 fact1298 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1300 : CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic55 _ _ _ fact1268 fact1299 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1301 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic33 _ _ _ fact1267 fact1300 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1302 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1194 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1303 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic33 _ _ _ fact1010 fact1201 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1304 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic33 _ _ _ fact1024 fact1207 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1305 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic33 _ _ _ fact1009 fact1213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1306 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1218 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1307 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic33 _ _ _ fact979 fact1222 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1308 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1224 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1309 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic8 _ _ _ fact1182 fact1185 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1310 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic55 _ _ _ fact988 fact418 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1311 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic33 _ _ _ fact1309 fact1310 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1312 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1313 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic55 _ _ _ fact1165 fact421 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1314 : TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic33 _ _ _ fact1312 fact1313 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1315 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic55 _ _ _ fact1267 fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1316 : CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic33 _ _ _ fact1298 fact1315 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1317 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic38 _ _ _ fact427 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1318 : ¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic31 _ _ _ fact1317 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1319 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic55 _ _ _ fact1010 fact429 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1320 : FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic33 _ _ _ fact1199 fact1319 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1321 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic15 _ _ _ fact1181 fact1183 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1322 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic55 _ _ _ fact1024 fact431 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1323 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic33 _ _ _ fact1321 fact1322 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1324 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic38 _ _ _ fact433 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1325 : ¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic31 _ _ _ fact1324 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1326 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic38 _ _ _ fact435 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1327 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic31 _ _ _ fact1326 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1328 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic55 _ _ _ fact979 fact432 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1329 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic33 _ _ _ fact1220 fact1328 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic38 _ _ _ fact434 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1331 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) :=
  propLogic31 _ _ _ fact1330 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))
theorem fact1332 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1333 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact1332 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1334 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1335 : RegularSpace Circle :=
  propLogic3 _ _ fact1334 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1336 : BaireSpace Circle :=
  propLogic8 _ _ _ fact1333 fact1335 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact1337 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1338 : LocallyCompactSpace Circle :=
  propLogic10 _ _ _ fact1337 fact1332 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact1339 : T2Space Circle :=
  propLogic3 _ _ fact1334 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1340 : TopologyByExample.KCSpace Circle :=
  propLogic0 _ _ fact1339 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact1341 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic3 _ _ fact1340 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1342 : Nonempty Circle := by
  have h2679 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h2679
theorem fact1343 : BaireSpace (Circle × Circle) :=
  have _h2680 : Nonempty Circle := condition1342
  have _h2681 : Nonempty Circle := condition1342
  propLogic82 _ _ _ _ _ fact1336 fact1338 fact1341 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1344 : T2Space (Circle × Circle) :=
  propLogic83 _ _ fact1339 fact1339 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1345 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic0 _ _ fact1344 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1346 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic0 _ _ fact1345 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1347 : CompactSpace (Circle × Circle) :=
  propLogic83 _ _ fact1332 fact1332 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1348 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1349 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact1348 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1350 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1351 : ¬(Countable Circle) :=
  propLogic11 _ _ _ fact1349 fact1350 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact1352 : ¬(Countable (Circle × Circle)) :=
  have _h2696 : Nonempty Circle := condition1342
  have _h2697 : Nonempty Circle := condition1342
  propLogic81 _ _ fact1351 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1353 : T1Space Circle :=
  propLogic0 _ _ fact1339 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1354 : TopologyByExample.DSpace Circle :=
  propLogic0 _ _ fact1353 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact1355 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic83 _ _ fact1354 fact1354 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1356 : TopologyByExample.SoberSpace Circle :=
  propLogic0 _ _ fact1339 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact1357 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic83 _ _ fact1356 fact1356 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1358 : TopologyByExample.TDSpace Circle :=
  propLogic0 _ _ fact1353 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact1359 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic83 _ _ fact1358 fact1358 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1360 : TopologicalSpace.SeparableSpace Circle :=
  propLogic10 _ _ _ fact1337 fact1332 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1361 : T0Space Circle :=
  propLogic10 _ _ _ fact1360 fact1350 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1362 : T0Space (Circle × Circle) :=
  propLogic83 _ _ fact1361 fact1361 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1363 : T1Space (Circle × Circle) :=
  propLogic83 _ _ fact1353 fact1353 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1364 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic83 _ _ fact1341 fact1341 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (Circle)))
theorem fact1365 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1366 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1367 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic9 _ _ _ fact998 fact1366 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1368 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1369 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact980 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1370 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact1369 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1371 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact1370 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1372 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1373 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic46 _ _ _ fact979 fact1371 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1374 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact1375 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1374 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1376 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic5 _ _ _ fact896 fact1375 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1377 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic9 _ _ _ fact908 fact1376 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1378 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1377 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1379 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact893 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1380 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact892 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1381 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact883 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1382 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic9 _ _ _ fact908 fact1376 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1383 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact1384 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1385 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact1384 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1386 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact1383 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1387 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic46 _ _ _ fact910 fact1385 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared02
