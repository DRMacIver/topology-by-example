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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CantorSet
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
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart01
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
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MultipleOriginArcs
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
import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
theorem fact0 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact1 : BaireSpace TopologyByExample.ArensFort :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact2 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact3 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact4 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact5 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact6 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact7 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact8 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic5 _ _ _ fact7 fact6 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact9 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact10 : T0Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact11 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact12 : T1Space TopologyByExample.ArensFort :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact13 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic19 _ _ _ fact8 fact5 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact14 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact15 : ¬(Subsingleton Bool) :=
  have h25 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h25
  (by
    let X := Bool
    let h_nontrivial := h25
    exact (not_subsingleton X))
theorem fact16 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact17 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact18 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic82 _ _ _ fact17 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact19 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact20 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact21 : T2Space Bool :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact22 : T1Space Bool :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact23 : T1Space (ℕ → Bool) :=
  propLogic45 _ _ fact22 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact24 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact25 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic10 _ _ _ fact24 fact19 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact26 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact28 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic45 _ _ fact27 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact29 : BaireSpace (ℕ → Bool) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact30 : T2Space (ℕ → Bool) :=
  propLogic45 _ _ fact21 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact31 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact32 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
theorem fact33 : Finite Bool :=
  have h59 : Finite Bool := inferInstance
  let : Finite Bool := h59
  (by
    let X := Bool
    let h_finite := h59
    exact (inferInstance))
theorem fact34 : CompactSpace Bool :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact35 : CompactSpace (ℕ → Bool) :=
  propLogic45 _ _ fact34 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact36 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact37 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic45 _ _ fact36 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact38 : RegularSpace Bool :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact39 : RegularSpace (ℕ → Bool) :=
  propLogic45 _ _ fact38 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact40 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic83 _ _ fact34 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact41 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic26 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact42 : PrespectralSpace (ℕ → Bool) :=
  propLogic29 _ _ _ fact37 fact41 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact43 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact44 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact45 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
theorem fact46 : ¬(Finite (ℕ → Bool)) :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact47 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact48 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact47 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact49 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact50 : FirstCountableTopology (ℕ → Bool) :=
  propLogic45 _ _ fact49 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact51 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact52 : T0Space Bool :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact53 : T0Space (ℕ → Bool) :=
  propLogic45 _ _ fact52 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact54 : SecondCountableTopology (ℕ → Bool) :=
  propLogic45 _ _ fact48 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact55 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic84 _ _ _ _ fact53 fact54 fact44 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic10 _ _ _ fact24 fact19 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact57 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → Bool)))
theorem fact58 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → Bool)))
theorem fact59 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact60 : T2Space Circle :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact61 : T1Space Circle :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact62 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact63 : ¬(DiscreteTopology Circle) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact64 : ¬(AlexandrovDiscrete Circle) :=
  propLogic13 _ _ _ fact61 fact63 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact65 : TopologyByExample.KCSpace Circle :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact66 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact67 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic85 _ _ _ _ _ fact66 fact60 fact59 fact62 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact68 : ¬(PrespectralSpace Circle) :=
  propLogic2 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact69 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact70 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact71 : RegularSpace Circle :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact72 : BaireSpace Circle :=
  propLogic26 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact73 : TopologyByExample.TDSpace Circle :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact74 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic10 _ _ _ fact73 fact64 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact75 : WeaklyLocallyCompactSpace Circle :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact76 : LocallyCompactSpace Circle :=
  propLogic26 _ _ _ fact71 fact75 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Circle)))
theorem fact77 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact78 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact79 : ¬(Countable Circle) :=
  propLogic86 _ _ _ fact63 fact78 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact80 : TopologyByExample.DSpace Circle :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact81 : FirstCountableTopology Circle :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact82 : TopologyByExample.SoberSpace Circle :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact83 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic87 _ _ _ _ fact82 fact81 fact79 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (Circle)))
theorem fact84 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic10 _ _ _ fact73 fact64 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact85 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
theorem fact86 : SecondCountableTopology Circle :=
  propLogic21 _ _ _ fact70 fact85 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
theorem fact87 : T0Space Circle :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Circle)))
theorem fact88 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact89 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact90 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact91 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact92 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic26 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact93 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact94 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact95 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact96 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact97 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact98 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact99 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact100 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact101 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h181 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h181
  have h182 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h181
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h182
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h181
    let h_infinite := h182
    exact (Infinite.not_finite))
theorem fact102 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact89 fact101 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact103 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact104 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact105 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact106 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic26 _ _ _ fact104 fact105 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact107 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact108 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h195 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h195
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h195
    exact (not_countable))
theorem fact109 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact110 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact111 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact113 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact114 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact96 fact110 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact115 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact113 fact108 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact116 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact117 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact118 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ _ fact117 fact92 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact119 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact120 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact121 : TopologyByExample.BSpace Bool :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact122 : BaireSpace Bool :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact123 : TopologyByExample.CSpace Bool :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact124 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact125 : PrespectralSpace Bool :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact126 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact127 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact128 : TopologyByExample.KCSpace Bool :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact129 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact130 : TopologyByExample.SoberSpace Bool :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact131 : TopologyByExample.TDSpace Bool :=
  propLogic5 _ _ _ fact52 fact120 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact132 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact133 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact134 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact135 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact136 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact137 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact138 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact139 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic14 _ _ _ fact136 fact138 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact140 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic13 _ _ _ fact134 fact139 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact141 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
theorem fact142 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact141 fact140 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact143 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
theorem fact144 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact145 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact146 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact147 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic26 _ _ _ fact133 fact146 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact148 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic26 _ _ _ fact145 fact147 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
theorem fact149 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact150 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
theorem fact151 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact152 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact153 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact154 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact155 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact156 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic11 _ _ _ fact153 fact155 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact157 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ _ fact149 fact156 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact158 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic26 _ _ _ fact147 fact146 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact159 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact160 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact161 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact162 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact163 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact164 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
theorem fact165 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic87 _ _ _ _ fact164 fact163 fact138 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact166 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact141 fact140 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact167 : T0Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact168 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
theorem fact169 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact170 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact171 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact172 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact173 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact174 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact175 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact176 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact177 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact178 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact179 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact180 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact181 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact182 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact183 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact184 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact185 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact186 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact187 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact188 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact189 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact190 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact191 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact192 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact193 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic6 _ _ _ fact189 fact192 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact194 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact195 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact196 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact197 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h334 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h333 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact196 h334
    exact h333
theorem fact198 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact199 : TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic39 _ _ _ _ _ _ _ _ _ _ fact197 fact198 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact200 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact201 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact202 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact203 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact204 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact205 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic40 _ _ fact204 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact206 : ¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ _ fact199 fact205 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact207 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact208 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact209 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic26 _ _ _ fact197 fact208 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact210 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic26 _ _ _ fact209 fact208 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
theorem fact211 : BaireSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic88 _ _ fact210 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
theorem fact212 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact213 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic37 _ _ fact212 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact214 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact215 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ _ fact214 fact195 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact216 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact217 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic89 _ _ _ _ fact197 fact208 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact218 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact216 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact219 : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ fact217 fact218 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact220 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact221 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact222 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact223 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact224 : ¬(Countable (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic38 _ _ fact223 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact225 : TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact226 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact227 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact228 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact229 : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic38 _ _ fact228 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
theorem fact230 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact231 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact232 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic47 _ _ _ fact230 fact231 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact233 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic90 _ _ _ fact212 fact232 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact234 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact235 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic40 _ _ fact234 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
theorem fact236 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ _ fact214 fact195 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact237 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact238 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic40 _ _ fact237 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact239 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ fact197 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact240 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact212 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact241 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic37 _ _ fact240 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact242 : T2Space TopologyByExample.MisraE0 := inferInstance
theorem fact243 : T1Space TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem fact244 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem fact245 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact244 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact246 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
theorem fact247 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic13 _ _ _ fact243 fact246 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact248 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem fact249 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
theorem fact250 : T0Space TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
theorem fact251 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
theorem fact252 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact253 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic6 _ _ _ fact250 fact252 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
theorem fact254 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ _ fact248 fact253 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
theorem fact255 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
theorem fact256 : BaireSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MisraE0)))
theorem fact257 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraE0)))
theorem fact258 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic10 _ _ _ fact257 fact247 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact259 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
theorem fact260 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact244 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact261 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
theorem fact262 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
theorem fact263 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact264 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic14 _ _ _ fact242 fact263 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
theorem fact265 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact266 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic9 _ _ _ fact262 fact265 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact267 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
theorem fact268 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
theorem fact269 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact270 : TopologyByExample.DSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraE0)))
theorem fact271 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraE0)))
theorem fact272 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic91 _ _ _ fact242 fact271 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraE0)))
theorem fact273 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem fact274 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic92 _ _ _ _ fact273 fact243 fact246 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact275 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
theorem fact276 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic10 _ _ _ fact257 fact247 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact277 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact278 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraE0)))
theorem fact279 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact280 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact281 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact282 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact283 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact284 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact285 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact286 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact287 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact288 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact289 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact290 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact291 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact292 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact293 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic10 _ _ _ fact283 fact291 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact294 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact295 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic18 _ _ _ fact289 fact292 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact296 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact297 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic14 _ _ _ fact296 fact290 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact298 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact299 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ _ fact296 fact279 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact300 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact301 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact302 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact301 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact303 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic6 _ _ _ fact296 fact302 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact304 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact305 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact306 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact307 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact308 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact309 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact310 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact311 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact310 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact312 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact313 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact314 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact315 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact316 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact317 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact318 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic18 _ _ _ fact312 fact315 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact319 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic18 _ _ _ fact306 fact313 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact320 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact321 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ _ fact320 fact304 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact322 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact323 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact324 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact325 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact319 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact326 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic6 _ _ _ fact320 fact324 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact327 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact328 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact329 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact330 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic13 _ _ _ fact327 fact329 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition331 : Nonempty (CofiniteTopology ℕ) := by
  have h535 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h535
  have h534 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h535
    exact (inferInstance))
  exact h534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition332 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h537 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h537
theorem fact333 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h536 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h538 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact330 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact334 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact333 («conditional_rule.open-extension-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact335 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact336 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact337 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h545 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h546 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact336 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact338 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact337 («conditional_rule.open-extension-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact339 : Countable (CofiniteTopology ℕ) :=
  have h554 : Countable ℕ := inferInstance
  let : Countable ℕ := h554
  (by
    let X := ℕ
    let h_countable := h554
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact340 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact341 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h557 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h557
  (by
    let X := ℕ
    let h_infinite := h557
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact342 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic44 _ _ _ _ fact339 fact340 fact341 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact343 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h559 : Nonempty (CofiniteTopology ℕ) := condition331
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact344 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h561 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h562 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic53 _ _ _ _ _ _ _ fact343 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact345 : ¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact344 («conditional_rule.open-extension-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact346 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h567 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h568 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact335 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact347 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact346 («conditional_rule.open-extension-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact348 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact349 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h573 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h574 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic54 _ _ _ _ _ fact348 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact350 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact349 («conditional_rule.open-extension-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact351 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact352 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h579 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h580 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact351 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact353 : ¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact352 («conditional_rule.open-extension-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact354 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact340 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact355 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact356 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact357 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic45 _ _ fact356 («conditional_rule.open-extension-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact358 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact359 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h595 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h596 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact358 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact360 : ¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact359 («conditional_rule.open-extension-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact361 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h603 : Countable ℕ := inferInstance
  let : Countable ℕ := h603
  (by
    let X := ℕ
    let h_countable := h603
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact362 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact363 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact364 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact365 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact362 fact364 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact366 : FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic45 _ _ fact365 («conditional_rule.open-extension-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition367 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h611 : Nonempty (CofiniteTopology ℕ) := condition331
  let : Nonempty (CofiniteTopology ℕ) := h611
  have h612 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h612
  have h610 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h610
theorem fact368 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h613 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition367
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact369 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact370 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h617 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h618 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact369 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact371 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact370 («conditional_rule.open-extension-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact372 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact373 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h623 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h624 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic63 _ _ _ _ _ fact372 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact374 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact373 («conditional_rule.open-extension-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact375 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact361 fact363 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact376 : SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic45 _ _ fact375 («conditional_rule.open-extension-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact378 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact379 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h635 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h636 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic56 _ _ _ fact378 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact380 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact379 («conditional_rule.open-extension-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact381 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact340 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact382 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact383 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact381 fact382 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact384 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic45 _ _ fact383 («conditional_rule.open-extension-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact385 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact340 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact386 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact387 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact388 : T0Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic45 _ _ fact387 («conditional_rule.open-extension-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact389 : ¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h656 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition367
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact390 : ¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h659 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition367
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact391 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h663 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h664 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic58 _ _ _ _ _ fact377 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact392 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic43 _ _ fact391 («conditional_rule.open-extension-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact393 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h668 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition367
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact394 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h672 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h673 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h672
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h672
    let h_countable_bounded := h673
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition395 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h675 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h676 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h675
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h676
  have h674 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h675
    let h_nonempty := h676
    exact (inferInstance))
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition396 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h678 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h678
theorem fact397 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h677 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic59 _ _ _ _ _ _ _ fact394 fact310 fact325 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact398 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h682 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h683 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic54 _ _ _ _ _ fact307 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact399 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h687 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h687
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact400 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact399 fact308 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact401 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact402 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact403 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h694 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h694
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h694
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact404 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic12 _ _ _ _ fact401 fact402 fact403 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact405 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact404 fact312 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact406 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact407 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h698 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h699 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact406 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact408 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact403 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact409 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact408 fact315 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic14 _ _ _ fact401 fact406 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact411 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact412 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h710 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h711 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic55 _ _ _ fact411 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact413 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact403 fact318 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact414 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact415 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h718 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h719 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact414 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact416 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ _ fact401 fact402 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact417 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact416 fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact418 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact401 fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact419 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact420 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h730 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h731 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact419 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact421 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact422 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h736 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact421 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact423 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h740 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h741 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic58 _ _ _ _ _ fact410 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact424 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact425 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact424 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact427 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact426 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact428 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic11 _ _ _ fact425 fact427 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact429 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact430 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact429 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact431 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h755 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition395
  have _h756 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact430 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition432 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h760 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h761 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h760
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h761
  have h759 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h760
    let h_nonempty := h761
    exact (inferInstance))
  exact h759
theorem fact433 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h762 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h763 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact330 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact434 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h766 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h767 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact336 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact435 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h771 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h771
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact436 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact437 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact438 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact439 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact438 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact440 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h776 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h777 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic59 _ _ _ _ _ _ _ fact435 fact437 fact439 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact441 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h780 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h781 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact335 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact442 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h784 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic54 _ _ _ _ _ fact348 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact443 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h789 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h789
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact444 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact445 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact443 fact444 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact446 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact447 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact446 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact448 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact447 fact436 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact449 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact450 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact451 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact450 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact452 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact453 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact451 fact452 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact454 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h805 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h806 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact351 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact455 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact456 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h809 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h810 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic56 _ _ _ fact455 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact457 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h813 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h814 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact358 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact458 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact459 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact458 fact364 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact460 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact461 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h823 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h824 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic66 _ _ _ fact460 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact462 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact450 fact437 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact463 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h829 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h830 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact369 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact464 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h833 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h834 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic63 _ _ _ _ _ fact372 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact465 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h839 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h839
  have h840 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h839
    let h_countable_bounded := h840
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact466 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact467 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h842 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic40 _ _ fact466 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact468 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact469 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ _ fact468 fact455 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact470 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact471 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h850 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h851 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic56 _ _ _ fact470 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact472 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ _ fact468 fact449 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact473 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact472 fact382 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact474 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact468 fact386 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact475 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact476 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h862 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h863 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic56 _ _ _ fact475 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact477 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact478 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h868 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h869 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact477 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact479 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h872 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic58 _ _ _ _ _ fact469 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact480 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h876 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition332
  propLogic61 _ _ _ fact328 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact481 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact482 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact481 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition483 : Nonempty TopologyByExample.SpecRealSpace := by
  have h883 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h883
theorem fact484 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h882 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h884 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact482 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact485 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact486 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact487 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h889 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h890 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact486 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact488 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact489 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact490 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact489 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact491 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact492 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact493 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h899 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h900 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic59 _ _ _ _ _ _ _ fact435 fact490 fact492 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact494 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h903 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h904 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact485 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact495 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact446 fact488 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact496 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact495 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact497 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact498 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact443 fact497 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact499 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact447 fact489 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact500 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact501 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact451 fact500 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact502 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact503 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h923 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h924 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact502 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact504 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h927 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h928 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact455 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact505 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact506 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact507 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h933 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h934 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact506 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact508 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h937 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  propLogic40 _ _ fact481 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact509 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact510 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h942 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h943 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic55 _ _ _ fact509 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact511 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact450 fact490 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact512 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h948 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h949 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic58 _ _ _ _ _ fact505 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact513 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h952 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic40 _ _ fact466 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact514 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h955 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h956 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact470 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact515 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact516 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h959 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h960 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact515 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact517 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact518 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact468 fact517 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact519 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h965 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h966 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact475 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact520 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact475 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact521 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h971 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h972 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact520 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact522 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h975 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h976 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic58 _ _ _ _ _ fact469 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact523 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact524 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact525 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact526 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact527 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ _ fact525 fact526 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact528 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact529 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h990 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h991 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact528 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact530 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h997 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h997
  (by
    let X := ℕ
    let h_infinite := h997
    exact (inferInstance))
theorem fact531 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h999 : Countable ℕ := inferInstance
  let : Countable ℕ := h999
  have h1000 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1000
  (by
    let X := ℕ
    let h_countable := h999
    let h_infinite := h1000
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact532 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact530 fact531 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact533 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact534 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1003 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1004 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact533 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact535 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic24 _ _ _ fact354 fact378 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact536 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact537 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1011 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1012 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact536 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact538 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1015 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1016 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic53 _ _ _ _ _ _ _ fact343 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact539 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1019 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1020 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact535 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact540 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact541 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact540 fact488 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact542 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact543 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact544 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact543 fact497 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact545 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact546 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact545 fact489 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact547 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact545 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact548 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact547 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact549 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact548 fact500 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact550 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact551 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1040 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1041 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact550 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact552 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic26 _ _ _ fact517 fact492 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact553 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact354 fact552 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact554 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact555 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact556 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact555 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact557 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1052 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1053 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact556 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact558 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1056 : Nonempty (CofiniteTopology ℕ) := condition331
  propLogic40 _ _ fact481 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact559 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact560 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1061 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1062 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic55 _ _ _ fact559 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact561 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact547 fact490 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact562 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact381 fact533 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact563 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1069 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1070 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic58 _ _ _ _ _ fact562 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact564 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact565 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1075 : Nonempty (CofiniteTopology ℕ) := condition331
  propLogic40 _ _ fact564 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact566 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1078 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1079 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact378 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact567 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1082 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1083 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact515 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact568 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact385 fact517 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact569 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact570 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1090 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1091 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact569 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact571 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1095 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1095
  (by
    let X := ℕ
    let h_infinite := h1095
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact572 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1096 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1097 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact571 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact573 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1100 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1101 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic58 _ _ _ _ _ fact377 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact574 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact575 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1105 : Nonempty (CofiniteTopology ℕ) := condition331
  propLogic64 _ _ _ _ _ _ fact543 fact361 fact340 fact341 fact574 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact576 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1107 : Nonempty (CofiniteTopology ℕ) := condition331
  have _h1108 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact575 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact577 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition578 : Nonempty (CofiniteTopology ℝ) := by
  have h1112 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1113 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1112
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1113
  have h1114 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1112
    let h_uncountable := h1113
    exact (inferInstance))
  let : Infinite ℝ := h1114
  have h1111 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1112
    let h_uncountable := h1113
    let h_infinite := h1114
    exact (inferInstance))
  exact h1111
theorem fact579 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1115 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic59 _ _ _ _ _ _ _ fact577 fact310 fact325 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact580 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1119 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic54 _ _ _ _ _ fact307 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact581 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact582 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact581 fact308 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact583 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact584 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact583 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact585 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact584 fact309 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact586 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact584 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact587 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact588 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact587 fact311 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact589 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact590 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1139 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1140 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1139
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1140
  (by
    let X := ℝ
    let h_continuum := h1139
    let h_uncountable := h1140
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact591 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1142 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1143 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1142
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1143
  have h1144 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1142
    let h_uncountable := h1143
    exact (inferInstance))
  let : Infinite ℝ := h1144
  (by
    let X := ℝ
    let h_continuum := h1142
    let h_uncountable := h1143
    let h_infinite := h1144
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact592 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic65 _ _ _ _ fact589 fact590 fact591 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact593 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1146 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1147 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact592 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact594 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact595 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact594 fact313 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact596 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1155 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1156 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1155
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1156
  (by
    let X := ℝ
    let h_continuum := h1155
    let h_uncountable := h1156
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact597 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1157 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic40 _ _ fact596 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact599 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact600 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1162 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1163 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic55 _ _ _ fact599 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact601 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact586 fact310 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact602 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact603 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1170 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1171 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact602 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact604 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact605 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact604 fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact606 : T0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact607 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact606 fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact608 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1182 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1183 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic61 _ _ _ fact322 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact609 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1187 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1188 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1187
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1188
  have h1189 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1187
    let h_uncountable := h1188
    exact (inferInstance))
  let : Infinite ℝ := h1189
  (by
    let X := ℝ
    let h_continuum := h1187
    let h_uncountable := h1188
    let h_infinite := h1189
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact610 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1190 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1191 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact609 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact611 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1194 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1195 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic58 _ _ _ _ _ fact598 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact612 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact613 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact606 fact612 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact614 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1202 : Nonempty (CofiniteTopology ℝ) := condition578
  have _h1203 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact613 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact615 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact616 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact615 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition617 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1208 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1208
theorem fact618 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1209 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1210 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic59 _ _ _ _ _ _ _ fact616 fact310 fact325 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact619 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact620 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact619 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact621 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact620 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact622 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact621 fact306 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact623 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1219 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic54 _ _ _ _ _ fact307 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact624 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact625 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact624 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact626 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact625 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact627 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1227 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact626 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact628 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact620 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact629 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact628 fact309 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact630 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact619 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact631 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact630 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact632 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact631 fact311 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact633 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact634 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact633 fact312 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact635 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact636 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact635 fact313 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact637 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact626 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact638 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1247 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact637 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact639 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact619 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact640 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact639 fact315 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact641 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact642 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact643 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact642 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact644 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact641 fact643 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact645 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic47 _ _ _ fact628 fact644 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact646 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1263 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1264 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic55 _ _ _ fact645 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact647 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact630 fact310 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact648 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact626 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact649 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1271 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1272 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact648 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact650 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic18 _ _ _ fact622 fact636 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact651 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic18 _ _ _ fact633 fact639 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact652 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact651 fact318 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact653 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic18 _ _ _ fact621 fact635 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact654 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact653 fact319 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact655 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact656 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ _ fact655 fact619 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact657 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact656 fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact658 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact655 fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact659 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact660 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact659 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact661 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact641 fact660 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact662 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact615 fact661 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact663 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1299 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1300 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact662 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact664 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact665 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic18 _ _ _ fact641 fact633 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact666 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic24 _ _ _ fact665 fact642 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact667 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic14 _ _ _ fact664 fact666 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact668 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1309 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1310 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact667 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact669 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic4 _ _ fact654 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact670 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1315 : Nonempty TopologyByExample.KhalimskyLine := condition617
  have _h1316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact644 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition671 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1319 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1319
theorem fact672 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1320 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1321 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact482 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact673 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1324 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1325 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact486 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact674 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1328 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1329 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic53 _ _ _ _ _ _ _ fact281 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact675 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1332 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1333 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact485 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact676 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact283 fact488 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact677 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact676 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact678 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact285 fact497 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact679 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact286 fact489 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact680 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact288 fact500 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact681 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1346 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1347 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact550 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact682 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1350 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1351 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact290 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact683 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1354 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1355 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact291 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact684 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1358 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic40 _ _ fact481 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact685 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1361 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1362 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic55 _ _ _ fact293 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact686 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact287 fact490 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact687 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact688 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1367 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1368 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic63 _ _ _ _ _ fact687 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact689 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1371 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic40 _ _ fact564 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact690 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1374 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1375 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact298 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact691 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1378 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1379 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic61 _ _ _ fact515 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact692 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic26 _ _ _ fact296 fact517 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact693 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1384 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1385 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact300 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact694 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1388 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1389 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact301 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact695 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1392 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1393 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic58 _ _ _ _ _ fact297 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact696 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1396 : Nonempty TopologyByExample.NatUpperSpace := condition671
  have _h1397 : Nonempty TopologyByExample.SpecRealSpace := condition483
  propLogic56 _ _ _ fact303 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact697 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact698 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact699 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic9 _ _ _ fact697 fact698 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition700 : Nonempty TopologyByExample.Telophase := by
  have h1402 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition701 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1404 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1404
theorem fact702 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1403 : Nonempty TopologyByExample.Telophase := condition700
  have _h1405 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic67 _ _ _ fact699 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact703 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact704 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact703 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact705 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1410 : Nonempty TopologyByExample.Telophase := condition700
  have _h1411 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic70 _ _ _ fact704 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact706 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact707 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact708 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact707 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact709 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact710 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact711 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic18 _ _ _ fact708 fact710 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact712 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact711 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact713 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1422 : Nonempty TopologyByExample.Telophase := condition700
  have _h1423 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic74 _ _ _ _ _ _ _ fact706 fact709 fact712 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact714 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact715 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact714 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact716 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact704 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact717 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact715 fact716 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact718 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1432 : Nonempty TopologyByExample.Telophase := condition700
  have _h1433 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic70 _ _ _ fact717 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact719 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact720 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1436 : Nonempty TopologyByExample.Telophase := condition700
  have _h1437 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic75 _ _ _ _ _ fact719 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact721 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact722 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact723 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact722 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact724 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact721 fact723 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact725 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1444 : Nonempty TopologyByExample.Telophase := condition700
  have _h1445 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic70 _ _ _ fact703 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact726 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact727 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact726 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact728 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact729 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact727 fact728 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact730 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact714 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact731 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact730 fact710 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact732 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact733 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic3 _ _ fact732 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact734 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact735 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic27 _ _ _ fact734 fact708 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact736 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact735 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact737 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact733 fact736 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact738 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact739 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic10 _ _ _ fact722 fact738 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact740 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1468 : Nonempty TopologyByExample.Telophase := condition700
  have _h1469 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic71 _ _ _ fact739 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact741 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact726 fact709 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact742 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact715 fact716 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact743 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1476 : Nonempty TopologyByExample.Telophase := condition700
  have _h1477 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic73 _ _ _ _ _ fact742 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact744 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact732 fact735 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact745 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact746 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact745 fact711 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact747 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1484 : Nonempty TopologyByExample.Telophase := condition700
  have _h1485 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic67 _ _ _ fact698 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact748 : T0Space TopologyByExample.Telophase :=
  propLogic3 _ _ fact714 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact749 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact748 fact697 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact750 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact698 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact751 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1494 : Nonempty TopologyByExample.Telophase := condition700
  have _h1495 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic67 _ _ _ fact750 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact752 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact750 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact753 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1500 : Nonempty TopologyByExample.Telophase := condition700
  have _h1501 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic67 _ _ _ fact752 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact754 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition755 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1506 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1506
theorem fact756 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1507 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1508 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic78 _ _ _ _ _ _ _ fact281 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact757 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact758 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1511 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1512 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic75 _ _ _ _ _ fact757 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact759 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact760 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact759 fact285 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact761 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact762 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact763 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic29 _ _ _ fact761 fact762 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact764 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact763 fact289 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact765 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1521 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1522 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic67 _ _ _ fact290 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact766 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1525 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1526 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic71 _ _ _ fact293 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact767 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact768 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact769 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact770 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact769 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact771 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic13 _ _ _ fact767 fact770 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact772 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact768 fact771 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact773 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1537 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1538 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic73 _ _ _ _ _ fact772 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact774 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1541 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1542 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic67 _ _ _ fact298 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact775 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact768 fact299 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact776 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact777 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact776 fact296 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact778 : ¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1551 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1552 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic67 _ _ _ fact300 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact779 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1555 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1556 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic67 _ _ _ fact301 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact780 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1559 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1560 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic72 _ _ _ _ _ fact297 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact781 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1563 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1564 : Nonempty TopologyByExample.NatUpperSpace := condition671
  propLogic67 _ _ _ fact303 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact782 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact783 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic4 _ _ fact782 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact784 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic4 _ _ fact783 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact785 : Countable ℚ := inferInstance
theorem fact786 : SigmaCompactSpace ℚ :=
  propLogic4 _ _ fact785 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact787 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact788 : T2Space ℚ :=
  propLogic4 _ _ fact787 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact789 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact790 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact789 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact791 : ¬(BaireSpace ℚ) :=
  propLogic30 _ _ _ _ _ fact784 fact786 fact788 fact790 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition792 : Nonempty ℚ := by
  have h1580 : Nonempty ℚ := inferInstance
  exact h1580
theorem fact793 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1579 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1581 : Nonempty ℚ := condition792
  propLogic62 _ _ _ _ _ _ _ fact791 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact794 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1584 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1585 : Nonempty ℚ := condition792
  propLogic60 _ _ _ _ _ fact757 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact795 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic26 _ _ _ fact763 fact785 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact796 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact797 : T1Space ℚ :=
  propLogic3 _ _ fact788 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact798 : TopologyByExample.DSpace ℚ :=
  propLogic3 _ _ fact797 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact799 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic26 _ _ _ fact796 fact798 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact800 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact757 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact801 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1600 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1601 : Nonempty ℚ := condition792
  propLogic55 _ _ _ fact800 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact802 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact803 : TopologyByExample.SoberSpace ℚ :=
  propLogic3 _ _ fact788 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact804 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic26 _ _ _ fact802 fact803 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact805 : TopologyByExample.TDSpace ℚ :=
  propLogic3 _ _ fact797 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact806 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic26 _ _ _ fact768 fact805 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact807 : T0Space ℚ :=
  propLogic3 _ _ fact797 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact808 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic26 _ _ _ fact776 fact807 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact809 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic26 _ _ _ fact767 fact797 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact810 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact811 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1618 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1619 : Nonempty ℚ := condition792
  propLogic56 _ _ _ fact810 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact812 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic4 _ _ fact804 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
theorem fact813 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact810 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact814 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ _ fact776 fact813 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact815 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1628 : Nonempty TopologyByExample.TwoLimitSequence := condition755
  have _h1629 : Nonempty ℚ := condition792
  propLogic56 _ _ _ fact814 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact816 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact817 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact818 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact819 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic52 _ _ _ _ fact816 fact817 fact818 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact820 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact821 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact820 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact822 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact823 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact824 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact825 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact826 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact827 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact826 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact828 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact829 : ¬(Finite TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact825 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact830 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact817 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact831 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic14 _ _ _ fact816 fact828 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact832 : ¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact833 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact825 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact834 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact835 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact836 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact837 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact828 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact838 : ¬(T2Space TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact837 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealScottSpace)))
theorem fact839 : ¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace) :=
  propLogic19 _ _ _ fact826 fact820 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact840 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact281 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact841 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact626 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact842 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic77 _ _ _ fact628 fact286 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact843 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic77 _ _ _ fact631 fact288 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact844 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact290 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact845 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact637 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact846 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic77 _ _ _ fact639 fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact847 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact848 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic77 _ _ _ fact630 fact287 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact849 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact850 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic18 _ _ _ fact621 fact635 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact851 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic77 _ _ _ fact850 fact294 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact852 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic77 _ _ _ fact651 fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact853 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact854 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic77 _ _ _ fact655 fact296 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact855 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact662 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact856 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact667 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact857 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact297 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact858 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic56 _ _ _ fact644 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact859 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact860 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact859 fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact861 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact623 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact862 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact627 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact863 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact864 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact863 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact865 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact864 fact629 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact866 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact867 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact868 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact867 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact869 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact868 fact632 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact870 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact871 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact870 fact634 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact872 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact873 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact872 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact874 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact875 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact874 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact876 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact877 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact876 fact640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact878 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic10 _ _ _ fact863 fact874 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact879 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact878 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact880 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact867 fact647 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact881 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact649 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact882 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact883 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact882 fact650 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact884 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic18 _ _ _ fact870 fact876 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact885 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact884 fact652 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact886 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact887 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic14 _ _ _ fact886 fact872 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact888 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact887 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact889 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact888 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact890 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact886 fact658 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact891 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact892 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact891 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact893 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact891 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact894 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact893 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact895 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact887 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact896 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact893 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact897 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic6 _ _ _ fact886 fact896 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact898 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact897 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact899 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact900 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact899 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition901 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1761 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition902 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h1763 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h1763
theorem fact903 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1762 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  have _h1764 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition902
  propLogic67 _ _ _ fact900 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact904 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic67 _ _ _ fact903 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact905 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact906 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact907 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact906 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact908 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact909 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic29 _ _ _ fact907 fact908 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact910 : TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact905 fact909 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact911 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact912 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact911 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact913 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact908 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact914 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact913 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact915 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact916 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic18 _ _ _ fact913 fact915 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact917 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact916 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact918 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have _h1787 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  have _h1788 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition902
  propLogic74 _ _ _ _ _ _ _ fact912 fact914 fact917 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact919 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact859 fact918 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact920 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact905 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact921 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact907 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact922 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic29 _ _ _ fact921 fact913 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact923 : TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact920 fact922 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact924 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact925 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1801 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  have _h1802 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition902
  propLogic75 _ _ _ _ _ fact924 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact926 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic67 _ _ _ fact925 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact927 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact907 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact928 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact908 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact929 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic29 _ _ _ fact927 fact928 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact930 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact864 fact929 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact931 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact906 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact932 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact933 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact914 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact934 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic29 _ _ _ fact932 fact933 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact935 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact868 fact934 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact936 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic70 _ _ _ fact872 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact937 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1827 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  propLogic40 _ _ fact899 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact938 : ¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic67 _ _ _ fact937 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact939 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic70 _ _ _ fact878 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact940 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic29 _ _ _ fact931 fact914 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact941 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact867 fact940 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact942 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact943 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic29 _ _ _ fact942 fact915 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact944 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic18 _ _ _ fact922 fact943 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact945 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact882 fact944 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact946 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic70 _ _ _ fact888 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact947 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact948 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1846 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  have _h1847 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition902
  propLogic67 _ _ _ fact947 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact949 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic67 _ _ _ fact948 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact950 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact911 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact951 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact952 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic29 _ _ _ fact950 fact951 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact953 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic76 _ _ _ fact886 fact952 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact954 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic70 _ _ _ fact891 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact955 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic70 _ _ _ fact893 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact956 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic70 _ _ _ fact887 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact957 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic70 _ _ _ fact897 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact958 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1866 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  have _h1867 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic67 _ _ _ fact699 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact959 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic67 _ _ _ fact958 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact960 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact907 fact707 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact961 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact280 fact960 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact962 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact281 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact963 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact921 fact708 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact964 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact282 fact963 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact965 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1882 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  have _h1883 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic75 _ _ _ _ _ fact924 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact966 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic67 _ _ _ fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact967 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact968 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact967 fact723 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact969 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact285 fact968 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact970 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact707 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact971 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact927 fact970 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact972 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact286 fact971 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact973 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact932 fact728 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact974 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact288 fact973 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact975 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact976 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact975 fact734 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact977 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact289 fact976 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact978 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact290 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact979 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact906 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact980 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact979 fact736 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact981 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact292 fact980 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact982 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact293 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact983 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact931 fact709 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact984 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact287 fact983 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact985 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact942 fact710 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact986 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic18 _ _ _ fact963 fact985 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact987 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact294 fact986 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact988 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic18 _ _ _ fact975 fact979 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact989 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact988 fact735 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact990 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact295 fact989 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact991 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact992 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1934 : Nonempty TopologyByExample.PosetTwoZeros := condition901
  have _h1935 : Nonempty TopologyByExample.NatTopScottSpace := condition701
  propLogic67 _ _ _ fact698 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact993 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic67 _ _ _ fact992 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact994 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact950 fact697 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact995 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic76 _ _ _ fact296 fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact996 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact300 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact997 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact998 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact297 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact999 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic70 _ _ _ fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1000 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact1001 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1002 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic9 _ _ _ fact1000 fact1001 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1003 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact1002 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1004 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1005 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact1004 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1006 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact1005 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1007 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact281 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1008 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact1004 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1009 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact1010 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact1009 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1011 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact284 fact1010 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1012 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact1009 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1013 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact285 fact1012 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1014 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact1009 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1015 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact286 fact1014 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1016 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1014 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1017 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact1016 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1018 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact288 fact1017 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1019 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact290 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1020 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact1021 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact1020 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1022 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact292 fact1021 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1023 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact287 fact1016 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1024 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact1025 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact294 fact1024 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1026 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact295 fact1020 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1027 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1028 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact1001 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1029 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic77 _ _ _ fact296 fact1000 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1030 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic56 _ _ _ fact297 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1031 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact819 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1032 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact821 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1033 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact822 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1034 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1035 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1034 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1036 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact1035 fact306 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1037 : TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact823 fact1036 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1038 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2016 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2017 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic54 _ _ _ _ _ fact307 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1039 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1038 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1040 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact825 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1041 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact820 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1042 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact451 fact311 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1043 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact827 fact1042 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1044 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2030 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2031 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact502 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1045 : ¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1044 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1046 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2036 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2037 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact455 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1047 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1046 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1048 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2042 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2043 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact506 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1049 : ¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1048 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1050 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact458 fact315 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1051 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact830 fact1050 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1052 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact450 fact310 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1053 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact826 fact1052 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2056 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2057 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic61 _ _ _ fact317 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1054 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2062 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2063 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic58 _ _ _ _ _ fact505 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1057 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1056 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1058 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2068 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic40 _ _ fact466 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1059 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1058 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1060 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2073 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2074 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic56 _ _ _ fact470 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1061 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1060 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1062 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic79 _ _ _ fact836 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1063 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic26 _ _ _ fact468 fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1064 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic81 _ _ _ fact816 fact1063 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2085 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition432
  have _h2086 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition396
  propLogic58 _ _ _ _ _ fact469 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1066 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic80 _ _ _ fact1065 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1067 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact1068 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact1069 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact1068 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact1070 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact1071 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic25 _ _ _ fact1069 fact1070 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact1072 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact719 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact719 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1074 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic19 _ _ _ fact1068 fact1067 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact1075 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact745 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1076 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic19 _ _ _ fact726 fact703 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared02
