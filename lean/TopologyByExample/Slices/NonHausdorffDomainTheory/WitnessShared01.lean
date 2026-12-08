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
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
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
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
Generated shared base-space witness facts (shard 01).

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
theorem fact0 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact1 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact2 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact3 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact4 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact5 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact6 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact7 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact8 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact9 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact10 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact11 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact12 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact13 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact14 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact15 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact16 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact17 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact18 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact20 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact21 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact22 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact23 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic24 _ _ _ _ fact7 fact11 fact17 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact25 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic18 _ _ _ fact22 fact24 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact27 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact28 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact29 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact30 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact31 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact32 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic9 _ _ _ fact31 fact30 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact33 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact34 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact35 : T0Space TopologyByExample.ArensFort :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact36 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact37 : T1Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact38 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic14 _ _ _ fact32 fact29 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact39 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact40 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact41 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact42 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic7 _ _ _ fact39 fact41 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact43 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact44 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact45 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact46 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact47 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact48 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact49 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ _ fact46 fact48 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact50 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact51 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact52 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact53 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact54 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact55 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact56 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact57 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact58 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact59 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact60 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact61 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact62 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact63 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact64 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h80 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h80
  (by
    let X := ℕ
    let h_infinite := h80
    exact (inferInstance))
theorem fact65 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h82 : Countable ℕ := inferInstance
  let : Countable ℕ := h82
  have h83 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h83
  (by
    let X := ℕ
    let h_countable := h82
    let h_infinite := h83
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact66 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic19 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact67 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact68 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact69 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact70 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact71 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact72 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ fact69 fact71 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact73 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact74 : Countable (CofiniteTopology ℕ) :=
  have h98 : Countable ℕ := inferInstance
  let : Countable ℕ := h98
  (by
    let X := ℕ
    let h_countable := h98
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact75 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h100 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h100
  (by
    let X := ℕ
    let h_infinite := h100
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact76 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic21 _ _ _ _ fact74 fact68 fact75 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact77 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have h103 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h103
  have _h102 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h103
    exact (inferInstance))
  propLogic5 _ _ fact76 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact78 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h106 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h106
  (by
    let X := ℕ
    let h_infinite := h106
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact79 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact80 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact81 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact82 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact83 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h116 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h116
  (by
    let X := ℕ
    let h_infinite := h116
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact84 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact85 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact86 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact87 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact88 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact89 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact90 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact91 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic7 _ _ _ fact90 fact71 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact92 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h132 : Countable ℕ := inferInstance
  let : Countable ℕ := h132
  (by
    let X := ℕ
    let h_countable := h132
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact93 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact94 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact95 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact68 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ _ fact95 fact67 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact97 : ¬(Subsingleton (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact98 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h143 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h143
  (by
    let X := ℕ
    let h_infinite := h143
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact99 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact64 fact97 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℕ)))
theorem fact100 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact101 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  propLogic18 _ _ _ fact90 fact100 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℕ)))
theorem fact102 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact103 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact104 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact105 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact106 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact107 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact108 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact109 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact110 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact111 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact112 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact113 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact114 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h175 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h175
  have h176 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h175
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h176
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h175
    let h_infinite := h176
    exact (Infinite.not_finite))
theorem fact115 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact102 fact114 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact116 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact117 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact118 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact119 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact120 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact121 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h189 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h189
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h189
    exact (not_countable))
theorem fact122 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact123 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact124 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact125 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact126 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact127 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic16 _ _ _ fact109 fact123 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact128 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact126 fact121 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact129 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact130 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact131 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic9 _ _ _ fact130 fact105 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact132 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact133 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
theorem fact134 : T2Space TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
theorem fact135 : T1Space TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
theorem fact136 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
theorem fact137 : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact138 : ¬(AlexandrovDiscrete TopologyByExample.ErdosSpace) :=
  propLogic7 _ _ _ fact135 fact137 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
theorem fact139 : TopologyByExample.KCSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ErdosSpace)))
theorem fact140 : ¬(PrespectralSpace TopologyByExample.ErdosSpace) :=
  propLogic23 _ _ _ fact139 fact136 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact141 : ¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace) :=
  propLogic5 _ _ fact140 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
theorem fact142 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) := TopologyByExample.ErdosSpace.not_secondCategory
theorem fact143 : ¬(BaireSpace TopologyByExample.ErdosSpace) :=
  have _h227 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  propLogic5 _ _ fact142 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ErdosSpace)))
theorem fact144 : SecondCountableTopology TopologyByExample.ErdosSpace := inferInstance
theorem fact145 : LindelofSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosSpace)))
theorem fact146 : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
theorem fact147 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic17 _ _ _ fact145 fact146 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact148 : ¬(LocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact149 : ¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace) :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact150 : TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ErdosSpace)))
theorem fact151 : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact152 : TopologyByExample.SoberSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ErdosSpace)))
theorem fact153 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic6 _ _ _ fact152 fact148 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact154 : ¬(Countable TopologyByExample.ErdosSpace) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact155 : TopologyByExample.DSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ErdosSpace)))
theorem fact156 : ¬(Finite TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact157 : FirstCountableTopology TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosSpace)))
theorem fact158 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact159 : TopologyByExample.TDSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ErdosSpace)))
theorem fact160 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace) :=
  propLogic11 _ _ _ fact159 fact138 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ErdosSpace)))
theorem fact161 : T0Space TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
theorem fact162 : TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ErdosSpace)))
theorem fact163 : Finite Bool :=
  have h265 : Finite Bool := inferInstance
  let : Finite Bool := h265
  (by
    let X := Bool
    let h_finite := h265
    exact (inferInstance))
theorem fact164 : AlexandrovDiscrete Bool :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact165 : TopologyByExample.BSpace Bool :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact166 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact167 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact168 : BaireSpace Bool :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact169 : TopologyByExample.CSpace Bool :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact170 : CompactSpace Bool :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact171 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact172 : PrespectralSpace Bool :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact173 : ¬(Subsingleton Bool) :=
  have h284 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h284
  (by
    let X := Bool
    let h_nontrivial := h284
    exact (not_subsingleton X))
theorem fact174 : ¬(PreconnectedSpace Bool) :=
  propLogic23 _ _ _ fact166 fact173 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact175 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact176 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact177 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact178 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact179 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact180 : T2Space Bool :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact181 : TopologyByExample.KCSpace Bool :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact182 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact183 : RegularSpace Bool :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact184 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact185 : T0Space Bool :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact186 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic10 _ _ _ fact163 fact185 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scott» (X := (Bool)))
theorem fact187 : TopologyByExample.SoberSpace Bool :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact188 : TopologyByExample.TDSpace Bool :=
  propLogic9 _ _ _ fact185 fact164 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact189 : T1Space Bool :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact190 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact191 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact192 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact193 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact194 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic6 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact195 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact196 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact197 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact198 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact199 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic16 _ _ _ fact196 fact198 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact200 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact201 : BaireSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ _ fact197 fact200 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact202 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact203 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact204 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact205 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact206 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact207 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact208 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact209 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic22 _ _ _ fact207 fact196 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact210 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact211 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic11 _ _ _ fact202 fact208 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact212 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic16 _ _ _ fact196 fact198 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact213 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact214 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact215 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact216 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic18 _ _ _ fact192 fact215 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact217 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact218 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h359 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h358 : T2Space TopologyByExample.OmegaOne := propLogic0 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact217 h359
    exact h358
theorem fact219 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact220 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact221 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact220 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact222 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact223 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOne) :=
  propLogic7 _ _ _ fact219 fact222 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact224 : TopologyByExample.TDSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOne)))
theorem fact225 : ¬(TopologyByExample.CSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact224 fact223 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact226 : ¬(TopologyByExample.BSpace TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact225 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOne)))
theorem fact227 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact228 : BaireSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OmegaOne)))
theorem fact229 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact230 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne)))
theorem fact231 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact232 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic16 _ _ _ fact227 fact219 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact233 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact234 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic25 _ _ _ _ fact218 fact232 fact233 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact235 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ _ fact218 fact233 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact236 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ _ fact235 fact233 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact237 : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogic26 _ _ _ fact234 fact236 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
theorem fact238 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact239 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact240 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact241 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact240 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact242 : TopologyByExample.DSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OmegaOne)))
theorem fact243 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact244 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact245 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact246 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact224 fact223 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact247 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact240 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact248 : TopologyByExample.SoberSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OmegaOne)))
theorem fact249 : T0Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact227 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact250 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.OmegaOne)))
theorem fact251 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact252 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact251 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact253 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact254 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact255 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact256 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact257 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact258 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact259 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact260 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact261 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact262 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact261 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact263 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact264 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ _ fact258 fact263 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact265 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
theorem fact266 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact267 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h429 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h428 : T2Space TopologyByExample.OpenLongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact265 h429
    exact h428
theorem fact268 : T1Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact269 : T0Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact270 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact271 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic17 _ _ _ fact254 fact262 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact272 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact273 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact274 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact275 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic5 _ _ fact274 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact276 : BaireSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instBaireSpace
theorem fact277 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact278 : TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.SpecRealSpace)))
theorem fact279 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact280 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact281 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact282 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact283 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact284 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact285 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact286 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact287 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ _ fact284 fact286 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact288 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact289 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic11 _ _ _ fact277 fact288 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact290 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact291 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact292 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact293 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact294 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact295 : ¬(TotallySeparatedSpace TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SpecRealSpace)))
theorem fact296 : ¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic18 _ _ _ fact284 fact295 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SpecRealSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
