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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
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
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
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
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact7 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact8 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact9 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact10 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact11 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact12 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact13 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact14 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact15 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact16 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact17 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact18 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact20 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact21 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact22 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact23 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic37 _ _ _ _ fact7 fact11 fact17 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact25 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic6 _ _ _ fact22 fact24 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact27 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact28 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact29 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact30 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact31 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact32 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic5 _ _ _ fact31 fact30 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact33 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact34 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact35 : T0Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact36 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact37 : T1Space TopologyByExample.ArensFort :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact38 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic19 _ _ _ fact32 fact29 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact39 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact40 : ¬(Subsingleton Bool) :=
  have h55 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h55
  (by
    let X := Bool
    let h_nontrivial := h55
    exact (not_subsingleton X))
theorem fact41 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact42 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact43 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic83 _ _ _ fact42 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact44 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact45 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact46 : T2Space Bool :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact47 : T1Space Bool :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact48 : T1Space (ℕ → Bool) :=
  propLogic68 _ _ fact47 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact49 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact50 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic10 _ _ _ fact49 fact44 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact51 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact52 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic68 _ _ fact52 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact54 : BaireSpace (ℕ → Bool) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact55 : T2Space (ℕ → Bool) :=
  propLogic68 _ _ fact46 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact56 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact57 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
theorem fact58 : Finite Bool :=
  have h89 : Finite Bool := inferInstance
  let : Finite Bool := h89
  (by
    let X := Bool
    let h_finite := h89
    exact (inferInstance))
theorem fact59 : CompactSpace Bool :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact60 : CompactSpace (ℕ → Bool) :=
  propLogic68 _ _ fact59 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact61 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact62 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic68 _ _ fact61 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact63 : RegularSpace Bool :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact64 : RegularSpace (ℕ → Bool) :=
  propLogic68 _ _ fact63 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact65 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic84 _ _ fact59 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact66 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic11 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact67 : PrespectralSpace (ℕ → Bool) :=
  propLogic51 _ _ _ fact62 fact66 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact68 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact69 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact70 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
theorem fact71 : ¬(Finite (ℕ → Bool)) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact72 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact73 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact74 : FirstCountableTopology (ℕ → Bool) :=
  propLogic68 _ _ fact73 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact75 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact76 : T0Space Bool :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact77 : T0Space (ℕ → Bool) :=
  propLogic68 _ _ fact76 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact78 : SecondCountableTopology (ℕ → Bool) :=
  propLogic68 _ _ fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact79 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic85 _ _ _ _ fact77 fact78 fact69 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic10 _ _ _ fact49 fact44 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact81 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → Bool)))
theorem fact82 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → Bool)))
theorem fact83 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h136 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h137 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h136
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h137
  (by
    let X := ℝ
    let h_continuum := h136
    let h_uncountable := h137
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact84 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact85 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact86 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact88 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact89 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic20 _ _ _ fact86 fact88 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact90 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact91 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact92 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact93 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact94 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact95 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact96 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact97 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact98 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h159 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h160 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h159
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h160
  (by
    let X := ℝ
    let h_continuum := h159
    let h_uncountable := h160
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact99 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h162 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h163 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h162
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h163
  have h164 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h162
    let h_uncountable := h163
    exact (inferInstance))
  let : Infinite ℝ := h164
  (by
    let X := ℝ
    let h_continuum := h162
    let h_uncountable := h163
    let h_infinite := h164
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact100 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic70 _ _ _ _ fact85 fact98 fact99 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact101 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact102 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact103 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact104 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact105 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic10 _ _ _ fact104 fact84 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact106 : T0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact107 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h179 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h180 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h179
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h180
  have h181 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h179
    let h_uncountable := h180
    exact (inferInstance))
  let : Infinite ℝ := h181
  (by
    let X := ℝ
    let h_continuum := h179
    let h_uncountable := h180
    let h_infinite := h181
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact108 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact109 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact106 fact108 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact110 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact111 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact112 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact113 : AlexandrovDiscrete ℕ :=
  propLogic11 _ _ _ fact111 fact112 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact115 : BaireSpace ℕ :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact116 : ¬(Finite ℕ) :=
  have h199 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h199
  (by
    let X := ℕ
    let h_infinite := h199
    exact (Infinite.not_finite))
theorem fact117 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact110 fact116 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact118 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact119 : LocallyCompactSpace ℕ :=
  propLogic5 _ _ _ fact111 fact118 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact120 : PrespectralSpace ℕ :=
  propLogic51 _ _ _ fact112 fact119 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact121 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact122 : Countable ℕ :=
  have h208 : Countable ℕ := inferInstance
  let : Countable ℕ := h208
  (by
    let X := ℕ
    let h_countable := h208
    exact (inferInstance))
theorem fact123 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact124 : T2Space ℕ :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact125 : T1Space ℕ :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact126 : TopologyByExample.DSpace ℕ :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact127 : FirstCountableTopology ℕ :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℕ)))
theorem fact128 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact129 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact130 : SecondCountableTopology ℕ :=
  propLogic16 _ _ _ fact123 fact129 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact131 : TopologyByExample.SoberSpace ℕ :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact132 : T0Space ℕ :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact133 : TopologyByExample.TDSpace ℕ :=
  propLogic5 _ _ _ fact132 fact113 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact134 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact135 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h233 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h233
  have h234 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h233
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h234
  have h235 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h233
    let h_nontrivial := h234
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h235
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h233
    let h_nontrivial := h234
    let h_nonempty := h235
    exact (inferInstance))
theorem fact136 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact137 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact138 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact139 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact140 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact141 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact142 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact143 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact142 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact144 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact145 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact146 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact145 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact147 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h257 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h257
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h257
    exact (not_countable))
theorem fact148 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact149 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic77 _ _ fact135 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact150 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact151 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact152 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h266 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h266
  have h267 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h266
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h267
  have h268 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h266
    let h_nontrivial := h267
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h268
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h266
    let h_nontrivial := h267
    let h_nonempty := h268
    exact (not_subsingleton _))
theorem fact153 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact154 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact134 fact149 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact155 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact156 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact157 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact139 fact148 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact158 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic19 _ _ _ fact137 fact147 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact159 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact139 fact148 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact160 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact151 fact134 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact161 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic78 _ _ _ _ _ fact140 fact137 fact150 fact147 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact162 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact159 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact163 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact144 fact153 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact164 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact165 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact166 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact167 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact168 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact169 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact170 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact171 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact172 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact173 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact174 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact175 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact176 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact177 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact178 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact179 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact180 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact181 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact182 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact183 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact175 fact183 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact185 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact174 fact184 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact186 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact187 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact175 fact178 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact188 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic20 _ _ _ fact187 fact182 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact189 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact190 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact169 fact179 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact191 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact192 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic21 _ _ _ fact169 fact179 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact193 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact194 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact195 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ _ fact194 fact164 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact196 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact175 fact193 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact197 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic46 _ _ _ fact166 fact196 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact198 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic15 _ _ _ fact189 fact188 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact199 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact200 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact201 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact202 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact203 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h350 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h349 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact202 h350
    exact h349
theorem fact204 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact205 : TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ fact203 fact204 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact206 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact207 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact208 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact209 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact210 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ fact207 fact209 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact211 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ fact210 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact212 : ¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ _ fact205 fact211 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact213 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact214 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact215 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact216 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact217 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic86 _ _ _ _ fact203 fact216 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact218 : BaireSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ _ fact215 fact217 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact219 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact220 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ fact219 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact221 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact222 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ _ fact221 fact201 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact223 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact224 : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ _ fact217 fact223 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact225 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact226 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact227 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact228 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact229 : ¬(Countable (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ fact228 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact230 : TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact231 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact232 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact233 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact234 : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ fact233 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
theorem fact235 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact236 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact237 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact238 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic87 _ _ _ fact219 fact237 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic19 _ _ _ fact205 fact234 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ _ fact221 fact201 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact241 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact242 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ fact241 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact243 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ _ _ _ _ _ _ _ fact203 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact244 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact245 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ fact244 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact246 : ¬(LocallyConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
theorem fact247 : ¬(LocallyPathConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact248 : ¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact249 : T2Space TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact250 : T1Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact251 : TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact252 : ¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic10 _ _ _ fact251 fact248 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact253 : ¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact254 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraSparse.EnumeratedLimit)) := not_not_intro TopologyByExample.MisraSparse.EnumeratedLimit.isMeagre_univ
theorem fact255 : ¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  have _h429 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact256 : TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact257 : TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact256 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact258 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countablyParacompactSpace
theorem fact259 : ¬(CountablyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact260 : ¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact261 : TopologyByExample.PSpace TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
theorem fact262 : ¬(DiscreteTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact263 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic88 _ _ _ _ fact261 fact250 fact262 (fun _ _ _ ↦ «conditional_rule.p-space-weakly-locally-compact-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact264 : ¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact265 : ¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact266 : TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact267 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic9 _ _ _ fact266 fact264 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact268 : ¬(∀ S : Set (Set TopologyByExample.MisraSparse.EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
theorem fact269 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact270 : ¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact271 : TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact272 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact273 : ¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic80 _ _ _ fact249 fact272 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact274 : ¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic81 _ _ _ _ fact261 fact250 fact262 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact275 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact276 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic10 _ _ _ fact251 fact248 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact277 : ¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact278 : T0Space TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact279 : ¬(T25Space TopologyByExample.MisraSparse.EnumeratedLimit) := TopologyByExample.MisraSparse.EnumeratedLimit.not_t25Space
theorem fact280 : ¬(TotallySeparatedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact281 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
  propLogic4 _ _ fact256 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact282 : ¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
  propLogic6 _ _ _ fact278 fact280 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
theorem fact283 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact284 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact285 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact286 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact287 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact288 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact289 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact290 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact291 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact292 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact293 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact294 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact295 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact296 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact297 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic10 _ _ _ fact287 fact295 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact298 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact299 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic21 _ _ _ fact293 fact296 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact300 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact301 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic15 _ _ _ fact300 fact294 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact302 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact303 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ _ fact300 fact283 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact304 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact305 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact306 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact307 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic6 _ _ _ fact300 fact306 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact308 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h513 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h513
  (by
    let X := ℕ
    let h_infinite := h513
    exact (inferInstance))
theorem fact309 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h515 : Countable ℕ := inferInstance
  let : Countable ℕ := h515
  have h516 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h516
  (by
    let X := ℕ
    let h_countable := h515
    let h_infinite := h516
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact310 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic46 _ _ _ fact308 fact309 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact311 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact312 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact311 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact313 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact314 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact315 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact316 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact317 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic20 _ _ _ fact314 fact316 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact318 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact319 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact318 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact320 : Countable (CofiniteTopology ℕ) :=
  have h535 : Countable ℕ := inferInstance
  let : Countable ℕ := h535
  (by
    let X := ℕ
    let h_countable := h535
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact321 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h537 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h537
  (by
    let X := ℕ
    let h_infinite := h537
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact322 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic32 _ _ _ _ fact320 fact313 fact321 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact323 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have h540 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h540
  have _h539 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h540
    exact (inferInstance))
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact324 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact323 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact325 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact317 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact326 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact327 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact328 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact327 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact329 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact330 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact329 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact331 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact332 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact333 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact332 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact334 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact320 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact335 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact314 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact336 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact337 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact336 fact316 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact338 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact337 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact339 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h572 : Countable ℕ := inferInstance
  let : Countable ℕ := h572
  (by
    let X := ℕ
    let h_countable := h572
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact340 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact339 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact341 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact340 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact342 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h577 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h577
  have _h576 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h577
    exact (inferInstance))
  propLogic69 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact343 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact331 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact344 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact345 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact344 fact311 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact346 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact345 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact347 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact339 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact348 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact316 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact349 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact344 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact350 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic68 _ _ fact336 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact351 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h597 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h597
  have _h596 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h597
    exact (inferInstance))
  propLogic69 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact352 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h601 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h601
  have _h600 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h601
    exact (inferInstance))
  propLogic69 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ fact315 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact354 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have h607 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h607
  have _h606 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h607
    exact (inferInstance))
  propLogic69 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact355 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact356 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact357 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact358 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ _ _ fact355 fact357 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact359 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact358 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact360 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact361 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact362 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact363 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact362 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact364 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact365 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact366 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact365 fact355 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact367 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact366 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact368 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact369 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact370 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact371 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic17 _ _ _ _ fact364 fact367 fact370 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact372 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact357 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact373 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ _ fact371 fact372 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact374 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact373 («conditional_rule.open-extension-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact375 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact361 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact376 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact377 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact376 fact355 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact378 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact379 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ fact378 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact380 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact381 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact382 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact381 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact383 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact384 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic19 _ _ _ fact366 fact369 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact385 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact383 fact384 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact386 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact387 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact386 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact388 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact389 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact388 fact360 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact390 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact389 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact391 : Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ fact365 («conditional_rule.open-extension-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact392 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact393 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ fact392 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact394 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact395 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact394 («conditional_rule.open-extension-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact396 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact376 fact355 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact397 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact396 fact357 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact398 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact399 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact398 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact400 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact401 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact402 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic37 _ _ _ _ fact391 fact400 fact401 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact403 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact404 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact405 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact360 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact406 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact407 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ fact406 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact408 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic21 _ _ _ fact365 fact355 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact409 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact408 fact357 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact410 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact409 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact411 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact411 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact413 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact414 : PreconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact415 : ¬(TotallyDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ _ fact414 fact357 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact416 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact355 fact415 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact417 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact416 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact418 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact419 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact418 fact358 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact420 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact419 («conditional_rule.open-extension-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact421 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact398 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact422 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact421 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact423 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact424 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic35 _ _ fact423 («conditional_rule.open-extension-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact425 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ fact418 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact426 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact427 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ fact426 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact428 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic37 _ _ _ _ fact380 fact391 fact417 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact429 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ fact388 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact430 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic22 _ _ _ fact407 fact410 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact431 : T2Space TopologyByExample.MisraE0 := inferInstance
theorem fact432 : T1Space TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem fact433 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem fact434 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact435 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact434 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
theorem fact436 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic14 _ _ _ fact432 fact435 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact437 : ¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact438 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact437 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact439 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem fact440 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
theorem fact441 : T0Space TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact440 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
theorem fact442 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
theorem fact443 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact444 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic6 _ _ _ fact441 fact443 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
theorem fact445 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ _ fact439 fact444 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
theorem fact446 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
theorem fact447 : ¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact446 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact448 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact447 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact449 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact432 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraE0)))
theorem fact450 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic10 _ _ _ fact449 fact436 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact451 : ¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact450 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact452 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact451 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact453 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact454 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h786 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h787 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ _ _ fact453 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact455 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic53 _ _ _ fact454 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact456 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact455 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact457 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact458 : ¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact445 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact459 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact458 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact460 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
theorem fact461 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ _ fact441 fact442 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact462 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic15 _ _ _ fact431 fact461 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
theorem fact463 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact464 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic9 _ _ _ fact460 fact463 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact465 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact464 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact466 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact465 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact467 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
theorem fact468 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
theorem fact469 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact470 : ¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact471 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact470 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact472 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact473 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h822 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h823 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ fact472 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact474 : ¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic53 _ _ _ fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact475 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact474 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact476 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraE0)))
theorem fact477 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic80 _ _ _ fact431 fact476 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraE0)))
theorem fact478 : ¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact477 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact479 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact478 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact480 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem fact481 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic81 _ _ _ _ fact480 fact432 fact435 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact482 : ¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact483 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact482 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact484 : ¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact463 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact485 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact484 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact486 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact487 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact486 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
theorem fact488 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact487 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
theorem fact489 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact488 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact490 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact489 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact491 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic10 _ _ _ fact449 fact436 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact492 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact491 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact493 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact492 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact494 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact495 : ¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic50 _ _ _ fact494 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact496 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact495 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact497 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact498 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic15 _ _ _ fact497 fact472 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact499 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact500 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h874 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h875 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ fact499 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact501 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic53 _ _ _ fact500 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact502 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact501 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact503 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact504 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h882 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h883 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic50 _ _ _ fact503 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact505 : ¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic53 _ _ _ fact504 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact506 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact505 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact507 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact508 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact507 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact509 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic51 _ _ _ fact497 fact508 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact510 : T0Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic58 _ _ _ fact441 fact509 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact511 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic68 _ _ fact510 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact512 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h898 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h899 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ _ _ fact498 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact513 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic53 _ _ _ fact512 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact514 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic67 _ _ fact513 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact515 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact516 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h907 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h906 : T2Space ℝ := propLogic4 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact515 h907
    exact h906
theorem fact517 : T1Space ℝ :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact518 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact519 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact520 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact521 : ¬(Subsingleton ℝ) :=
  have _h913 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact522 : ¬(DiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact519 fact521 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact523 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic14 _ _ _ fact517 fact522 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact524 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h917 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h918 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact523 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact525 : TopologyByExample.KCSpace ℝ :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact526 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact527 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact526 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact528 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic22 _ _ _ fact519 fact527 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact529 : ¬(PrespectralSpace ℝ) :=
  propLogic2 _ _ _ fact525 fact528 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact530 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact531 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h931 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h932 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact530 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact532 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact533 : BaireSpace ℝ :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact534 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact535 : LocallyCompactSpace ℝ :=
  propLogic21 _ _ _ fact519 fact534 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact536 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic4 _ _ fact525 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact537 : BaireSpace (ℝ × ℝ) :=
  have _h941 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h942 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic64 _ _ _ _ _ fact533 fact535 fact536 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact538 : TopologyByExample.TDSpace ℝ :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact539 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic10 _ _ _ fact538 fact523 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact540 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h949 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h950 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact539 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact541 : T2Space (ℝ × ℝ) :=
  propLogic65 _ _ fact516 fact516 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact542 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact543 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact542 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact544 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h959 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h960 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact526 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact545 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h963 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h964 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact529 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact546 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact547 : ¬(Countable ℝ) :=
  propLogic12 _ _ _ fact546 fact521 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact548 : ¬(Countable (ℝ × ℝ)) :=
  have _h969 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h970 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact547 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact549 : TopologyByExample.DSpace ℝ :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact550 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact549 fact549 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact551 : ¬(Finite ℝ) :=
  propLogic1 _ _ fact526 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact552 : ¬(Finite (ℝ × ℝ)) :=
  have _h979 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h980 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact551 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact553 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic1 _ _ fact526 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h985 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h986 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact553 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact555 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic10 _ _ _ fact538 fact523 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact556 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h991 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h992 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic89 _ _ _ fact555 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact557 : TopologyByExample.SoberSpace ℝ :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact558 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact557 fact557 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact559 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic65 _ _ fact538 fact538 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact560 : T0Space ℝ :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact561 : T0Space (ℝ × ℝ) :=
  propLogic65 _ _ fact560 fact560 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact562 : T1Space (ℝ × ℝ) :=
  propLogic65 _ _ fact517 fact517 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact563 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact558 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
theorem fact564 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1009 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h1010 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic66 _ _ fact528 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact565 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1014 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h1015 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h1014
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h1014
    let h_countable_bounded := h1015
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact566 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact567 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact566 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact568 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact566 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact569 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact568 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact570 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact571 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic21 _ _ _ fact569 fact570 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact572 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact573 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have h1027 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1028 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1027
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1028
  have _h1026 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1027
    let h_nonempty := h1028
    exact (inferInstance))
  have _h1029 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic39 _ _ _ _ _ _ _ fact565 fact567 fact572 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact574 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact575 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1033 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1034 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1033
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1034
  have _h1032 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1033
    let h_nonempty := h1034
    exact (inferInstance))
  have _h1035 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic40 _ _ _ _ _ fact574 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact576 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1039 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1039
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact577 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact578 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact576 fact577 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact579 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact580 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact581 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1046 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h1046
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h1046
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact582 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic13 _ _ _ _ fact579 fact580 fact581 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact583 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact584 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact582 fact583 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact585 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact586 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1051 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1052 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1051
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1052
  have _h1050 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1051
    let h_nonempty := h1052
    exact (inferInstance))
  have _h1053 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ fact585 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact587 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact581 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact588 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact566 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact589 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact587 fact588 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact590 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic15 _ _ _ fact579 fact585 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact591 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact592 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1067 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1068 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1067
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1068
  have _h1066 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1067
    let h_nonempty := h1068
    exact (inferInstance))
  have _h1069 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ _ fact591 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact593 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic21 _ _ _ fact583 fact588 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact594 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact581 fact593 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact595 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact590 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact596 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1079 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1080 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1079
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1080
  have _h1078 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1079
    let h_nonempty := h1080
    exact (inferInstance))
  have _h1081 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ fact595 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact597 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ _ fact579 fact580 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact598 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact599 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ _ fact598 fact566 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact600 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact597 fact599 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact601 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact579 fact598 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact602 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact585 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact603 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1095 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1096 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1095
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1096
  have _h1094 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1095
    let h_nonempty := h1096
    exact (inferInstance))
  have _h1097 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ fact602 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact604 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact605 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1103 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1104 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1103
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1104
  have _h1102 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1103
    let h_nonempty := h1104
    exact (inferInstance))
  have _h1105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ fact604 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact606 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1109 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1110 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1109
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1110
  have _h1108 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1109
    let h_nonempty := h1110
    exact (inferInstance))
  have _h1111 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ _ _ fact590 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact607 : ¬(TotallySeparatedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact604 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact608 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic6 _ _ _ fact579 fact607 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact609 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have h1119 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1120 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1119
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1120
  have _h1118 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1119
    let h_nonempty := h1120
    exact (inferInstance))
  have _h1121 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ fact608 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact610 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact611 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact612 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic9 _ _ _ fact610 fact611 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact613 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1127 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1128 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1127
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1128
  have _h1126 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1127
    let h_nonempty := h1128
    exact (inferInstance))
  have _h1129 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic38 _ _ _ fact612 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact614 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact615 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact614 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact616 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact617 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact615 fact616 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact618 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1138 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1138
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact619 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact616 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact620 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact619 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact621 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact622 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic21 _ _ _ fact619 fact621 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact623 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact622 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact624 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have h1148 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1149 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1148
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1149
  have _h1147 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1148
    let h_nonempty := h1149
    exact (inferInstance))
  have _h1150 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic39 _ _ _ _ _ _ _ fact618 fact620 fact623 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact625 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact626 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact625 fact619 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact627 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact628 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact629 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact627 fact628 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact630 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ fact629 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
theorem fact631 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1162 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1162
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact632 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact628 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact633 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact631 fact632 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact634 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact627 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact635 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact616 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact636 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact634 fact635 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact637 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact614 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact638 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact637 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact639 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact620 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact640 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact638 fact639 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact641 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1183 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1183
  have h1184 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1183
    let h_countable_bounded := h1184
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact642 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact643 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1187 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1188 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1187
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1188
  have _h1186 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1187
    let h_nonempty := h1188
    exact (inferInstance))
  have _h1189 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ fact642 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact644 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact645 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1193 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1194 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1193
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1194
  have _h1192 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1193
    let h_nonempty := h1194
    exact (inferInstance))
  have _h1195 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ fact644 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact646 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact647 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact648 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ _ fact646 fact647 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact649 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1202 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1203 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1202
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1203
  have _h1201 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1202
    let h_nonempty := h1203
    exact (inferInstance))
  have _h1204 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ fact648 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact650 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact614 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact651 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact652 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic23 _ _ _ fact651 fact619 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact653 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact652 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact654 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact650 fact653 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ _ fact646 fact644 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact656 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact655 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact657 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1220 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1221 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1220
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1221
  have _h1219 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1220
    let h_nonempty := h1221
    exact (inferInstance))
  have _h1222 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic45 _ _ _ fact656 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact658 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact637 fact620 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact659 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1228 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1229 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1228
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1229
  have _h1227 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1228
    let h_nonempty := h1229
    exact (inferInstance))
  have _h1230 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ fact647 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact660 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact661 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1235 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic28 _ _ fact660 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact662 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact655 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact663 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1241 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1242 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1241
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1242
  have _h1240 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1241
    let h_nonempty := h1242
    exact (inferInstance))
  have _h1243 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ fact662 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact664 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1247 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1248 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1247
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1248
  have _h1246 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1247
    let h_nonempty := h1248
    exact (inferInstance))
  have _h1249 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic38 _ _ _ fact611 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact665 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic11 _ _ _ fact646 fact610 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact666 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact667 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1257 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1258 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1257
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1258
  have _h1256 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1257
    let h_nonempty := h1258
    exact (inferInstance))
  have _h1259 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ fact666 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact668 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact669 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1265 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1266 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1265
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1266
  have _h1264 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1265
    let h_nonempty := h1266
    exact (inferInstance))
  have _h1267 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ fact668 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact670 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1271 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1272 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1271
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1272
  have _h1270 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1271
    let h_nonempty := h1272
    exact (inferInstance))
  have _h1273 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ fact655 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact671 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact672 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact671 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact673 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact672 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact674 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact660 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact675 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ _ fact673 fact674 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact676 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact675 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact677 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h1288 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1289 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1288
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1289
  have _h1287 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1288
    let h_nonempty := h1289
    exact (inferInstance))
  have _h1290 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ fact676 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact678 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact679 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact680 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic9 _ _ _ fact678 fact679 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact681 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1296 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1297 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1296
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1297
  have _h1295 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1296
    let h_nonempty := h1297
    exact (inferInstance))
  have _h1298 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic38 _ _ _ fact680 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact682 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact683 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact682 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact684 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1304 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1305 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1304
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1305
  have _h1303 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1304
    let h_nonempty := h1305
    exact (inferInstance))
  have _h1306 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic38 _ _ _ fact683 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact685 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact686 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact685 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact687 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact686 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact688 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact689 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact688 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact690 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have h1316 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1317 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1316
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1317
  have _h1315 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1316
    let h_nonempty := h1317
    exact (inferInstance))
  have _h1318 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic39 _ _ _ _ _ _ _ fact618 fact687 fact689 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact691 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1322 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1323 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1322
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1323
  have _h1321 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1322
    let h_nonempty := h1323
    exact (inferInstance))
  have _h1324 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic38 _ _ _ fact682 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact692 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic11 _ _ _ fact627 fact685 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact693 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ fact692 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact694 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact685 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact695 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic11 _ _ _ fact631 fact694 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact696 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic11 _ _ _ fact634 fact686 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact697 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact687 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact698 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic11 _ _ _ fact638 fact697 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact699 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1342 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1343 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1342
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1343
  have _h1341 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1342
    let h_nonempty := h1343
    exact (inferInstance))
  have _h1344 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic41 _ _ _ fact644 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact700 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact701 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact700 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact702 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic11 _ _ _ fact650 fact701 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact703 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic11 _ _ _ fact637 fact687 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact704 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1354 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1355 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1354
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1355
  have _h1353 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1354
    let h_nonempty := h1355
    exact (inferInstance))
  have _h1356 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ fact647 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact705 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1360 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1361 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1360
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1361
  have _h1359 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1360
    let h_nonempty := h1361
    exact (inferInstance))
  have _h1362 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic41 _ _ _ fact662 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact706 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1366 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1367 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1366
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1367
  have _h1365 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1366
    let h_nonempty := h1367
    exact (inferInstance))
  have _h1368 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic38 _ _ _ fact679 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact707 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic11 _ _ _ fact646 fact678 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact708 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have h1374 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1375 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1374
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1375
  have _h1373 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1374
    let h_nonempty := h1375
    exact (inferInstance))
  have _h1376 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  propLogic44 _ _ _ _ _ fact655 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact709 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact710 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact709 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact711 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic14 _ _ _ fact507 fact710 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact712 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1384 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1384
  have _h1383 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1384
    exact (inferInstance))
  have _h1385 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact711 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact713 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact714 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact713 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact715 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1391 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1391
  have _h1390 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1391
    exact (inferInstance))
  have _h1392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact714 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact716 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1396 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1396
  have _h1395 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1396
    exact (inferInstance))
  have _h1397 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic47 _ _ _ _ _ _ _ fact323 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact717 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1401 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1401
  have _h1400 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1401
    exact (inferInstance))
  have _h1402 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact713 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact718 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1406 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1406
  have _h1405 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1406
    exact (inferInstance))
  have _h1407 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic40 _ _ _ _ _ fact453 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact719 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact720 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact721 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact719 fact720 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact722 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact723 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact329 fact722 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact724 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact722 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact725 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact724 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact726 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact332 fact725 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact727 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact728 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1422 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1422
  have _h1421 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1422
    exact (inferInstance))
  have _h1423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact727 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact729 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact507 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact730 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact314 fact729 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact731 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact732 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1433 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1433
  have _h1432 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1433
    exact (inferInstance))
  have _h1434 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact731 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact733 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact734 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact733 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact735 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact340 fact734 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact736 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact737 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1444 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1444
  have _h1443 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1444
    exact (inferInstance))
  have _h1445 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ fact736 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact738 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact331 fact724 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact739 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact740 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1451 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1451
  have _h1450 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1451
    exact (inferInstance))
  have _h1452 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact739 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact741 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact742 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1456 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1456
  have _h1455 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1456
    exact (inferInstance))
  have _h1457 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ _ _ fact741 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact743 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact339 fact733 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact744 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1463 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1463
  have _h1462 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1463
    exact (inferInstance))
  have _h1464 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact316 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact745 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact507 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact746 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact344 fact745 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact747 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact336 fact508 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact748 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact313 fact507 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact749 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact736 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact750 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1478 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1478
  have _h1477 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1478
    exact (inferInstance))
  have _h1479 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact749 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact751 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1483 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1483
  have _h1482 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1483
    exact (inferInstance))
  have _h1484 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ _ _ fact315 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact752 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1488 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1488
  have _h1487 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1488
    exact (inferInstance))
  have _h1489 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact709 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact753 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1493 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1494 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1493
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1494
  have h1495 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1493
    let h_uncountable := h1494
    exact (inferInstance))
  let : Infinite ℝ := h1495
  have _h1492 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1493
    let h_uncountable := h1494
    let h_infinite := h1495
    exact (inferInstance))
  have _h1496 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact711 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact754 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1500 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1501 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1500
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1501
  have h1502 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1500
    let h_uncountable := h1501
    exact (inferInstance))
  let : Infinite ℝ := h1502
  have _h1499 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1500
    let h_uncountable := h1501
    let h_infinite := h1502
    exact (inferInstance))
  have _h1503 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact714 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact755 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact756 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact755 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact757 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have h1509 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1510 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1509
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1510
  have h1511 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1509
    let h_uncountable := h1510
    exact (inferInstance))
  let : Infinite ℝ := h1511
  have _h1508 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1509
    let h_uncountable := h1510
    let h_infinite := h1511
    exact (inferInstance))
  have _h1512 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic39 _ _ _ _ _ _ _ fact91 fact724 fact756 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact758 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1516 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1517 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1516
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1517
  have h1518 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1516
    let h_uncountable := h1517
    exact (inferInstance))
  let : Infinite ℝ := h1518
  have _h1515 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1516
    let h_uncountable := h1517
    let h_infinite := h1518
    exact (inferInstance))
  have _h1519 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact713 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact759 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1523 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1524 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1523
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1524
  have h1525 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1523
    let h_uncountable := h1524
    exact (inferInstance))
  let : Infinite ℝ := h1525
  have _h1522 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1523
    let h_uncountable := h1524
    let h_infinite := h1525
    exact (inferInstance))
  have _h1526 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic40 _ _ _ _ _ fact453 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact760 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact94 fact720 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact761 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact95 fact722 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact762 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact97 fact725 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact763 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1536 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1537 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1536
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1537
  have h1538 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1536
    let h_uncountable := h1537
    exact (inferInstance))
  let : Infinite ℝ := h1538
  have _h1535 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1536
    let h_uncountable := h1537
    let h_infinite := h1538
    exact (inferInstance))
  have _h1539 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact727 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact764 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact86 fact729 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact765 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1545 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1546 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1545
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1546
  have h1547 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1545
    let h_uncountable := h1546
    exact (inferInstance))
  let : Infinite ℝ := h1547
  have _h1544 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1545
    let h_uncountable := h1546
    let h_infinite := h1547
    exact (inferInstance))
  have _h1548 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact731 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact766 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1551 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic28 _ _ fact83 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact767 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1555 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1556 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1555
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1556
  have h1557 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1555
    let h_uncountable := h1556
    exact (inferInstance))
  let : Infinite ℝ := h1557
  have _h1554 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1555
    let h_uncountable := h1556
    let h_infinite := h1557
    exact (inferInstance))
  have _h1558 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ fact736 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact768 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact96 fact724 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact769 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1564 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1565 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1564
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1565
  have h1566 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1564
    let h_uncountable := h1565
    exact (inferInstance))
  let : Infinite ℝ := h1566
  have _h1563 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1564
    let h_uncountable := h1565
    let h_infinite := h1566
    exact (inferInstance))
  have _h1567 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact739 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact770 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1571 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1572 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1571
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1572
  have h1573 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1571
    let h_uncountable := h1572
    exact (inferInstance))
  let : Infinite ℝ := h1573
  have _h1570 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1571
    let h_uncountable := h1572
    let h_infinite := h1573
    exact (inferInstance))
  have _h1574 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ _ _ fact741 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact771 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1577 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic28 _ _ fact101 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact772 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1581 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1582 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1581
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1582
  have h1583 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1581
    let h_uncountable := h1582
    exact (inferInstance))
  let : Infinite ℝ := h1583
  have _h1580 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1581
    let h_uncountable := h1582
    let h_infinite := h1583
    exact (inferInstance))
  have _h1584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact88 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact773 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact104 fact745 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact774 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact106 fact508 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact775 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact85 fact507 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact776 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1594 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1595 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1594
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1595
  have h1596 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1594
    let h_uncountable := h1595
    exact (inferInstance))
  let : Infinite ℝ := h1596
  have _h1593 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1594
    let h_uncountable := h1595
    let h_infinite := h1596
    exact (inferInstance))
  have _h1597 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact749 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact777 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1601 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1602 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1601
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1602
  have h1603 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1601
    let h_uncountable := h1602
    exact (inferInstance))
  let : Infinite ℝ := h1603
  have _h1600 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1601
    let h_uncountable := h1602
    let h_infinite := h1603
    exact (inferInstance))
  have _h1604 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ _ _ fact87 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact778 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1608 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1609 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1608
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1609
  have h1610 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1608
    let h_uncountable := h1609
    exact (inferInstance))
  let : Infinite ℝ := h1610
  have _h1607 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1608
    let h_uncountable := h1609
    let h_infinite := h1610
    exact (inferInstance))
  have _h1611 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact709 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact779 : ¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1614 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1615 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact711 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact780 : ¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1618 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1619 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact714 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact781 : Countable ℚ := inferInstance
theorem fact782 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact783 : T2Space ℚ :=
  propLogic4 _ _ fact782 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact784 : T1Space ℚ :=
  propLogic3 _ _ fact783 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact785 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem fact786 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic32 _ _ _ _ fact781 fact784 fact785 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
theorem fact787 : ¬(BaireSpace ℚ) :=
  have _h1630 : Nonempty ℚ := inferInstance
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℚ)))
theorem fact788 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic33 _ _ _ _ _ _ _ _ _ _ fact787 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact789 : ¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1633 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic47 _ _ _ _ _ _ _ fact788 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact790 : ¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1637 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1638 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact713 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact791 : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1641 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1642 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic40 _ _ _ _ _ fact453 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact792 : CompactSpace (OnePoint ℚ) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact793 : CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact792 fact720 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact794 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact795 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact794 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact796 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ fact795 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact797 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact796 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact798 : ¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1655 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1656 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact797 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact799 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic29 _ _ _ _ _ _ _ _ _ _ fact783 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact800 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic9 _ _ _ fact799 fact796 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact801 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1663 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1664 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact800 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact802 : ¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1667 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1668 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact727 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact803 : T1Space (OnePoint ℚ) :=
  propLogic24 _ _ fact784 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact804 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic3 _ _ fact803 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
theorem fact805 : TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact804 fact729 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact806 : ¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1677 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1678 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact731 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact807 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact808 : ¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1681 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic28 _ _ fact807 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact809 : ¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1684 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ fact736 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact810 : ¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1688 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ _ fact796 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact811 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1692 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1693 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact739 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact812 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1696 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1697 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ _ _ fact741 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact813 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic1 _ _ fact807 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact814 : ¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1702 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic28 _ _ fact813 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact815 : TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact799 fact755 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact816 : T0Space ℚ :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact817 : T0Space (OnePoint ℚ) :=
  propLogic24 _ _ fact816 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact818 : T0Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact817 fact508 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact819 : ¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1713 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1714 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact749 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact820 : TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic4 _ _ fact815 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact821 : ¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1719 : Nonempty (OnePoint ℚ) := inferInstance
  have _h1720 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic38 _ _ _ fact709 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact822 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact823 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact824 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact825 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact826 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ _ fact824 fact825 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact827 : AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact822 fact826 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact828 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact829 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact826 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact830 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact828 fact829 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact831 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact832 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact831 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact833 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact834 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact833 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact835 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact836 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ _ fact834 fact835 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact837 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact833 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact838 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact837 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact839 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact838 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact840 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1754 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1756 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1756
  have h1757 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1756
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1757
  have _h1755 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1756
    let h_infinite := h1757
    exact (inferInstance))
  propLogic39 _ _ _ _ _ _ _ fact832 fact836 fact839 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact841 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact828 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact842 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact829 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact843 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact841 fact842 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact844 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact845 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1766 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1768 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1768
  have h1769 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1768
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1769
  have _h1767 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1768
    let h_infinite := h1769
    exact (inferInstance))
  propLogic55 _ _ _ _ _ fact844 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact846 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1774 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1774
  have h1775 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1774
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1775
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1774
    let h_infinite := h1775
    exact (Infinite.not_finite))
theorem fact847 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact823 fact846 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact848 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1777 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1779 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1779
  have h1780 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1779
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1780
  have _h1778 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1779
    let h_infinite := h1780
    exact (inferInstance))
  propLogic38 _ _ _ fact847 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact849 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact828 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact850 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact829 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact851 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact849 fact850 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact852 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact853 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact852 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact854 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact836 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact855 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact853 fact854 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact856 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1798 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1798
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1798
    exact (not_countable))
theorem fact857 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1799 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1801 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1801
  have h1802 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1801
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1802
  have _h1800 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1801
    let h_infinite := h1802
    exact (inferInstance))
  propLogic38 _ _ _ fact856 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact858 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact859 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact837 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact860 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact859 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact861 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact858 fact860 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact862 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1811 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1813 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1813
  have h1814 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1813
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1814
  have _h1812 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1813
    let h_infinite := h1814
    exact (inferInstance))
  propLogic38 _ _ _ fact846 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact863 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact864 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact833 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact865 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact863 fact864 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact866 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact844 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact867 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1825 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1827 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1827
  have h1828 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1827
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1828
  have _h1826 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1827
    let h_infinite := h1828
    exact (inferInstance))
  propLogic45 _ _ _ fact866 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact868 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact852 fact836 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact847 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact870 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1835 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1837 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1837
  have h1838 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1837
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1838
  have _h1836 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1837
    let h_infinite := h1838
    exact (inferInstance))
  propLogic38 _ _ _ fact869 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact871 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact843 fact861 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact872 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact873 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact872 fact856 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact874 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1847 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic28 _ _ fact873 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact875 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic21 _ _ _ fact841 fact858 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact876 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact837 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact877 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact875 fact876 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact878 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact831 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact879 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ _ fact878 fact822 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact880 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact872 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact881 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ _ fact880 fact826 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact882 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact879 fact881 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact883 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact878 fact880 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact884 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact885 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact886 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact887 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact886 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact888 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic37 _ _ _ _ fact884 fact885 fact887 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact889 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1872 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1874 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1874
  have h1875 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1874
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1875
  have _h1873 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1874
    let h_infinite := h1875
    exact (inferInstance))
  propLogic41 _ _ _ fact888 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact890 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact866 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact891 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1880 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1882 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1882
  have h1883 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1882
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1883
  have _h1881 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1882
    let h_infinite := h1883
    exact (inferInstance))
  propLogic41 _ _ _ fact890 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact892 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact877 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact893 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact894 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact893 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact895 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic22 _ _ _ fact894 fact887 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact896 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1892 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1894 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1894
  have h1895 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1894
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1895
  have _h1893 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1894
    let h_infinite := h1895
    exact (inferInstance))
  propLogic41 _ _ _ fact895 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact897 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact898 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact897 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact899 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1900 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1901 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact898 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact900 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact901 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact897 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact902 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ _ fact900 fact901 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact903 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact904 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1910 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1911 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact903 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact905 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1914 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1915 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact902 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact906 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact907 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1918 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1919 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic56 _ _ _ _ _ fact906 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact908 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact909 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact910 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact909 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact911 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1926 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1927 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact910 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact912 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1930 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1931 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact908 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact913 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact914 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact915 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact916 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic46 _ _ _ fact914 fact915 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact917 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1938 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1939 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic50 _ _ _ fact916 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact918 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact919 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact918 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact920 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact921 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic51 _ _ _ fact919 fact920 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact922 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact923 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1946 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1947 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact922 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact924 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1950 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic28 _ _ fact897 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact925 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1953 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1954 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic52 _ _ _ fact909 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact926 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact927 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact926 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact928 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1959 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1960 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact927 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact929 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact918 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact930 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact931 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact930 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact932 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact931 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact933 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact929 fact932 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact934 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1971 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1972 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic54 _ _ _ _ _ fact933 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact935 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1975 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic28 _ _ fact901 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact936 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact937 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact936 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact938 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1980 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1981 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact937 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact939 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact940 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1984 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1985 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic53 _ _ _ fact939 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact941 : T0Space TopologyByExample.Telophase :=
  propLogic3 _ _ fact918 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact942 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact943 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic51 _ _ _ fact941 fact942 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact944 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h1992 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1993 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic73 _ _ _ _ _ fact936 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact945 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact946 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact947 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact948 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact947 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact949 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact950 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact949 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact951 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h2002 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2003 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ _ _ _ _ fact945 fact948 fact950 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact952 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2006 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2007 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ _ _ fact906 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact953 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact954 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2010 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2011 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic53 _ _ _ fact953 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact955 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact956 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic11 _ _ _ fact955 fact950 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact957 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic51 _ _ _ fact919 fact956 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact958 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact959 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic10 _ _ _ fact946 fact958 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact960 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2020 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2021 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic52 _ _ _ fact959 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact961 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact962 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic51 _ _ _ fact961 fact949 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact963 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact964 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2026 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2027 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic53 _ _ _ fact963 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact965 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic51 _ _ _ fact941 fact955 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact966 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact963 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact967 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2034 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2035 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic53 _ _ _ fact966 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact968 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact966 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact969 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2040 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h2041 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic53 _ _ _ fact968 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact970 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact962 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
theorem fact971 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2046 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2047 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic72 _ _ _ _ _ _ _ fact285 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact972 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact973 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2050 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2051 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ _ _ fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact974 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact975 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic51 _ _ _ fact974 fact289 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact976 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact977 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact978 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic51 _ _ _ fact976 fact977 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact979 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic51 _ _ _ fact978 fact293 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact980 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2060 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2061 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ fact294 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact981 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2064 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2065 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic52 _ _ _ fact297 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact982 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact983 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact982 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact984 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact985 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact984 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact986 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic14 _ _ _ fact982 fact985 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact987 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact983 fact986 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact988 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2076 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2077 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ _ _ fact987 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact989 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2080 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2081 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ fact302 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact990 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic51 _ _ _ fact983 fact303 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact991 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact982 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact992 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic51 _ _ _ fact991 fact300 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact993 : ¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2090 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2091 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ fact304 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact994 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2094 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2095 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ fact305 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact995 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2098 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2099 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic73 _ _ _ _ _ fact301 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact996 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2102 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h2103 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic53 _ _ _ fact307 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact997 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic0 _ _ fact795 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact998 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact997 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
theorem fact999 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic0 _ _ fact795 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact1000 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic0 _ _ fact999 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact1001 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact1000 («conditional_rule.open-extension-b-space» (X := (ℚ)))
theorem fact1002 : ¬(BaireSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact787 («conditional_rule.open-extension-baire» (X := (ℚ)))
theorem fact1003 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact999 («conditional_rule.open-extension-c-space» (X := (ℚ)))
theorem fact1004 : TopologyByExample.KCSpace ℚ :=
  propLogic3 _ _ fact783 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact1005 : TopologyByExample.CoherentSpace ℚ :=
  propLogic3 _ _ fact1004 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact1006 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact1005 («conditional_rule.open-extension-coherent» (X := (ℚ)))
theorem fact1007 : CompactSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
theorem fact1008 : ¬(PrespectralSpace ℚ) :=
  propLogic0 _ _ fact795 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact1009 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact1008 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
theorem fact1010 : TopologyByExample.SoberSpace ℚ :=
  propLogic3 _ _ fact783 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact1011 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic9 _ _ _ fact1010 fact795 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact1012 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact1011 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
theorem fact1013 : Countable (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact781 («conditional_rule.open-extension-countable» (X := (ℚ)))
theorem fact1014 : TopologyByExample.DSpace ℚ :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1015 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact1014 («conditional_rule.open-extension-d-space» (X := (ℚ)))
theorem fact1016 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact782 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1017 : FirstCountableTopology (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact1016 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
theorem fact1018 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact795 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
theorem fact1019 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ fact794 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1020 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1021 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact1020 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
theorem fact1022 : TopologyByExample.TDSpace ℚ :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic10 _ _ _ fact1022 fact997 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℚ)))
theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ)) :=
  propLogic35 _ _ fact1023 («conditional_rule.open-extension-scott» (X := (ℚ)))
theorem fact1025 : SecondCountableTopology ℚ :=
  propLogic21 _ _ _ fact781 fact1016 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact1026 : SecondCountableTopology (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact1025 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
theorem fact1027 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact1010 («conditional_rule.open-extension-sober» (X := (ℚ)))
theorem fact1028 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact1022 («conditional_rule.open-extension-t-d» (X := (ℚ)))
theorem fact1029 : T0Space (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact816 («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem fact1030 : ¬(T1Space (TopologyByExample.OpenExtension ℚ)) :=
  have _h2172 : Nonempty ℚ := inferInstance
  propLogic69 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact1031 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1032 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ) :=
  propLogic24 _ _ fact1031 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
theorem fact1033 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1034 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1033 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact1035 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1036 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact1035 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact1037 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1038 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1037 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1039 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic15 _ _ _ fact1036 fact1038 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact1040 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic14 _ _ _ fact1034 fact1039 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact1041 : ¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1040 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1042 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1034 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
theorem fact1043 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact1042 fact1040 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact1044 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1043 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
theorem fact1045 : ¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1044 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1046 : ¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1043 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1047 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic61 _ _ _ fact718 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1048 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1049 : CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic60 _ _ _ fact1048 fact721 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1050 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1033 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact1051 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1052 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1051 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1053 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1052 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1054 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1055 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact1054 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1056 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic22 _ _ _ fact1053 fact1055 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1057 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ _ fact1050 fact1056 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact1058 : ¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1057 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1059 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1060 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact1033 fact1059 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact1061 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact1060 fact1059 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1062 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1061 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1063 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic60 _ _ _ fact1062 fact726 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1064 : ¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1038 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1065 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1034 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact1066 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic60 _ _ _ fact1065 fact730 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1067 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact1037 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1068 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1067 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact1069 : ¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1068 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1070 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1071 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic60 _ _ _ fact1070 fact735 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1072 : LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic60 _ _ _ fact1061 fact738 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1073 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1033 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
theorem fact1074 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic79 _ _ _ _ fact1073 fact1070 fact1038 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1074 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1076 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact1042 fact1040 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact1077 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1076 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1078 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic62 _ _ _ fact1067 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1079 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic61 _ _ _ fact744 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1080 : TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic60 _ _ _ fact1042 fact746 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1081 : T0Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact1034 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact1082 : T0Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic60 _ _ _ fact1081 fact747 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1083 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic61 _ _ _ fact751 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1084 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact358 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1085 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1086 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact361 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1087 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact628 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1088 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic59 _ _ _ fact1087 fact378 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1089 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact369 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1090 : ¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact381 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1091 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact389 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1092 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic59 _ _ _ fact651 fact365 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1093 : TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic59 _ _ _ fact621 fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1094 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1095 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact398 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1096 : ¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact360 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1098 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1099 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1100 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic38 _ _ _ fact423 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1101 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ _ fact611 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1102 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic59 _ _ _ fact610 fact426 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1103 : TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic59 _ _ _ fact623 fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1104 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact1105 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact1104 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1106 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic38 _ _ _ fact1105 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1107 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1108 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact284 fact1107 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1109 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact285 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1110 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact1107 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1111 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact286 fact1110 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1112 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1113 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact1112 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1114 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact288 fact1113 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1115 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact1112 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1116 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact289 fact1115 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1117 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact1107 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1118 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact290 fact1117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1119 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact1110 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1120 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact1119 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1121 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact292 fact1120 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1122 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1123 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic38 _ _ _ fact1104 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1124 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact297 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1125 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact291 fact1119 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1126 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1127 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic21 _ _ _ fact1110 fact1126 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1128 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact298 fact1127 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1129 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact302 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1130 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact1131 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic38 _ _ _ fact1130 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1132 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1133 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic59 _ _ _ fact300 fact1132 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1134 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact304 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1135 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact305 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1136 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact301 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1137 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact307 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1138 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact680 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1139 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact683 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1140 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact285 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1141 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact682 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1142 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact685 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1143 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact288 fact1142 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1144 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact289 fact694 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1145 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact290 fact686 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1146 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact292 fact697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1147 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1148 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact296 fact701 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1149 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact291 fact687 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1150 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact1151 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact298 fact1150 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1152 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact299 fact700 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1153 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact302 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1154 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic38 _ _ _ fact679 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1155 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic59 _ _ _ fact300 fact678 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1156 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact301 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1157 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic50 _ _ _ fact680 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1158 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic50 _ _ _ fact683 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1159 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1160 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1161 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact1159 fact1160 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1162 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic50 _ _ _ fact682 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1163 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1164 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1165 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact1142 fact1164 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1166 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1167 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact694 fact1166 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1168 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1169 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact686 fact1168 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1170 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1171 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1172 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact1171 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1173 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact697 fact1172 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1174 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1175 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1174 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1176 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1177 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1176 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1178 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1179 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact701 fact1178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1180 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic10 _ _ _ fact1163 fact1176 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1181 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1180 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1182 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact687 fact1171 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1183 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1184 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact1150 fact1183 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1185 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1186 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic21 _ _ _ fact1185 fact1178 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1187 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact700 fact1186 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1188 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1189 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic15 _ _ _ fact1188 fact1174 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1190 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1189 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1191 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1190 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1192 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic50 _ _ _ fact679 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1193 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic58 _ _ _ fact678 fact1188 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1194 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1195 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1194 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1196 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1194 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1197 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1196 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1198 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1199 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1196 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1200 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic6 _ _ _ fact1188 fact1199 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1201 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic53 _ _ _ fact1200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1202 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1203 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1204 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic10 _ _ _ fact685 fact1203 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1205 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact679 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1206 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact1205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1207 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact1206 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1208 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic6 _ _ _ fact678 fact1207 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
