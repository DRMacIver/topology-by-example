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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.CofiniteReal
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
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MultipleOriginArcs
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
  propLogic44 _ _ _ _ fact7 fact11 fact17 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact25 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic6 _ _ _ fact22 fact24 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact27 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact28 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h37 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h38 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h37
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h37
    let h_countable_bounded := h38
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact29 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact30 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h40 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h40
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact31 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact32 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact33 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact34 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact35 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact36 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ _ fact33 fact35 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact37 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact38 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact39 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact40 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact41 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h59 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h59
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h59
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact42 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic74 _ _ _ _ fact40 fact26 fact41 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact43 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact44 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h63 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h63
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact45 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic17 _ _ _ fact40 fact44 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact46 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact47 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ fact40 fact43 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact48 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact50 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact51 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ _ fact40 fact26 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact52 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact53 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact54 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact55 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h84 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h84
  (by
    let X := ℕ
    let h_infinite := h84
    exact (inferInstance))
theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h86 : Countable ℕ := inferInstance
  let : Countable ℕ := h86
  have h87 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h87
  (by
    let X := ℕ
    let h_countable := h86
    let h_infinite := h87
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact57 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic50 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact58 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact59 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact60 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact61 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact62 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact63 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic23 _ _ _ fact60 fact62 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact64 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact65 : Countable (CofiniteTopology ℕ) :=
  have h102 : Countable ℕ := inferInstance
  let : Countable ℕ := h102
  (by
    let X := ℕ
    let h_countable := h102
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact66 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h104 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h104
  (by
    let X := ℕ
    let h_infinite := h104
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact67 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic51 _ _ _ _ fact65 fact59 fact66 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact68 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have h107 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h107
  have _h106 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h107
    exact (inferInstance))
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact69 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact70 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact71 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact72 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact73 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h118 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h118
  (by
    let X := ℕ
    let h_infinite := h118
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact74 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact75 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact76 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic23 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact77 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact78 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact79 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact80 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact81 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact82 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact83 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact84 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact85 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h136 : Countable ℕ := inferInstance
  let : Countable ℕ := h136
  (by
    let X := ℕ
    let h_countable := h136
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact86 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact87 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact88 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact89 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact88 fact58 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact90 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact91 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h147 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h147
  (by
    let X := ℕ
    let h_infinite := h147
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact92 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact55 fact82 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact93 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have h152 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h152
  have _h151 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h152
    exact (inferInstance))
  propLogic52 _ _ _ _ _ _ fact71 fact85 fact59 fact66 fact80 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact94 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact95 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact96 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact97 : AlexandrovDiscrete ℕ :=
  propLogic14 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact98 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact99 : BaireSpace ℕ :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact100 : ¬(Finite ℕ) :=
  have h167 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h167
  (by
    let X := ℕ
    let h_infinite := h167
    exact (Infinite.not_finite))
theorem fact101 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact94 fact100 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact102 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact103 : LocallyCompactSpace ℕ :=
  propLogic5 _ _ _ fact95 fact102 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact104 : PrespectralSpace ℕ :=
  propLogic15 _ _ _ fact96 fact103 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact105 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact106 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact107 : T2Space ℕ :=
  propLogic4 _ _ fact106 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact108 : T1Space ℕ :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact109 : TopologyByExample.DSpace ℕ :=
  propLogic3 _ _ fact108 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact110 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact111 : FirstCountableTopology ℕ :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact112 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact113 : TopologyByExample.SoberSpace ℕ :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact114 : T0Space ℕ :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact115 : TopologyByExample.TDSpace ℕ :=
  propLogic5 _ _ _ fact114 fact97 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact116 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact117 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h197 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h197
  have h198 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h197
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h198
  have h199 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h197
    let h_nontrivial := h198
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h199
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h197
    let h_nontrivial := h198
    let h_nonempty := h199
    exact (inferInstance))
theorem fact118 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact119 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact120 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact121 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact122 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact123 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact124 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact125 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact127 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact128 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ _ fact125 fact127 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact129 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact130 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact129 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact131 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h223 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h223
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h223
    exact (not_countable))
theorem fact132 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact133 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic75 _ _ fact117 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact134 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact135 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact116 fact133 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact136 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact137 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact138 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact121 fact132 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact139 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact119 fact131 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact140 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact121 fact132 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact141 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact142 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact141 fact116 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact143 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic76 _ _ _ _ _ fact122 fact119 fact134 fact131 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact144 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact145 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact146 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact147 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact148 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact149 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact150 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact151 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact152 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact153 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact154 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact155 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact156 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact157 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact158 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact159 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact160 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact161 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact162 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact163 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact164 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact165 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact166 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact167 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact168 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact169 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact170 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic6 _ _ _ fact166 fact169 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact171 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact172 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact173 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact174 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h281 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h281
  (by
    let I := Bool
    let h_nontrivial := h281
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
theorem fact175 : BaireSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.baireSpace))
theorem fact176 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact177 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact178 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic10 _ _ _ fact177 fact173 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact179 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact180 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h291 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h291
  have h292 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h291
    exact (inferInstance))
  let : Nonempty Bool := h292
  (by
    let I := Bool
    let h_nontrivial := h291
    let h_nonempty := h292
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact181 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact182 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact183 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact184 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact185 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact186 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact187 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact188 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic50 _ _ _ fact184 fact187 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact189 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact191 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact192 : ¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact193 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic10 _ _ _ fact177 fact173 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact194 : TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_soberSpace
theorem fact195 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact176 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact196 : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic22 _ _ _ fact183 fact174 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact197 : ¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic22 _ _ _ fact185 fact171 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact198 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact199 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact200 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact201 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h327 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h326 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact200 h327
    exact h326
theorem fact202 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact203 : TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ fact201 fact202 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact204 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact205 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact204 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact206 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact207 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact208 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ fact205 fact207 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact209 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ fact208 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact210 : ¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 _ _ _ fact203 fact209 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact211 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact212 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact213 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic14 _ _ _ fact201 fact212 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact214 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic14 _ _ _ fact213 fact212 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
theorem fact215 : BaireSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ fact214 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
theorem fact216 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact217 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ fact216 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact218 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact219 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ _ fact218 fact199 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact220 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic30 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact221 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic78 _ _ _ _ fact201 fact212 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact222 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact223 : LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic14 _ _ _ fact221 fact222 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact224 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact225 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact226 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact227 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact228 : ¬(Countable (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic79 _ _ fact227 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact229 : TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact230 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact231 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact232 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact233 : ¬(Finite (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic79 _ _ fact232 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
theorem fact234 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact235 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact236 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic66 _ _ _ fact234 fact235 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact237 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic80 _ _ _ fact216 fact236 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact238 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ fact238 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic10 _ _ _ fact218 fact199 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact241 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact242 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ fact241 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact243 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ fact201 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact244 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact216 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact245 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ fact244 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact246 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact247 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact248 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact249 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact250 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact251 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact252 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact253 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact254 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact255 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact254 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact256 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact257 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact258 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact259 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact260 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic10 _ _ _ fact250 fact258 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact261 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact262 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic24 _ _ _ fact256 fact259 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact263 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact264 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic26 _ _ _ fact263 fact257 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact265 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact266 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ _ fact263 fact246 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact267 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact268 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact269 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact270 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic6 _ _ _ fact263 fact269 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact271 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact272 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact273 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact274 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ _ fact271 fact273 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact275 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact274 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact276 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact277 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact278 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact279 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact278 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact280 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact281 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact282 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic19 _ _ _ fact281 fact271 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact283 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact284 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact285 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact286 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact287 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic20 _ _ _ _ fact280 fact283 fact286 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact288 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact289 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ _ fact287 fact288 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact290 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact289 («conditional_rule.open-extension-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact291 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact277 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact292 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact293 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic19 _ _ _ fact292 fact271 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact294 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact295 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ fact294 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact296 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact297 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact298 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact297 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact299 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact300 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ _ fact282 fact285 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact301 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact299 fact300 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact302 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact303 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact302 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact304 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact293 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact305 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact304 fact276 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact306 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact305 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact307 : Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ fact281 («conditional_rule.open-extension-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact308 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact309 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ fact308 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact310 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact311 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact310 («conditional_rule.open-extension-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact312 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic19 _ _ _ fact292 fact271 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact313 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact312 fact273 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact314 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact315 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact314 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact316 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic30 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact317 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact318 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic44 _ _ _ _ fact307 fact316 fact317 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact319 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact320 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact321 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact276 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact322 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact323 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ fact322 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact324 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic24 _ _ _ fact281 fact271 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact325 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact324 fact273 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact326 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact325 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact327 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact327 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact329 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact330 : PreconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact331 : ¬(TotallyDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ _ _ fact330 fact273 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact332 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact271 fact331 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact333 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact332 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact334 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact335 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact334 fact274 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact336 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact335 («conditional_rule.open-extension-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact337 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact338 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact337 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact339 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact340 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic79 _ _ fact339 («conditional_rule.open-extension-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact341 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ fact334 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact342 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact343 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ fact342 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact344 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic44 _ _ _ _ fact296 fact307 fact333 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact345 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ fact304 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact346 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic25 _ _ _ fact323 fact326 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact347 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact348 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact349 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact350 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic17 _ _ _ fact347 fact349 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact351 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h574 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h574
  have _h573 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h574
    exact (inferInstance))
  have _h575 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact350 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact352 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact351 («conditional_rule.open-extension-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact353 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact354 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact355 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h583 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h583
  have _h582 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h583
    exact (inferInstance))
  have _h584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact354 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact356 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact355 («conditional_rule.open-extension-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact357 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h590 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h590
  have _h589 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h590
    exact (inferInstance))
  have _h591 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic40 _ _ _ _ _ _ _ fact68 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact358 : ¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact357 («conditional_rule.open-extension-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact359 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h597 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h597
  have _h596 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h597
    exact (inferInstance))
  have _h598 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact353 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact360 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact359 («conditional_rule.open-extension-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact361 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact362 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h604 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h604
  have _h603 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h604
    exact (inferInstance))
  have _h605 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ _ _ fact361 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact363 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact362 («conditional_rule.open-extension-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact364 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact365 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h611 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h611
  have _h610 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h611
    exact (inferInstance))
  have _h612 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact364 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact366 : ¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact365 («conditional_rule.open-extension-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact367 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact368 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact60 fact367 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact369 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic12 _ _ fact368 («conditional_rule.open-extension-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact370 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact371 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h626 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h626
  have _h625 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h626
    exact (inferInstance))
  have _h627 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact370 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact372 : ¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact371 («conditional_rule.open-extension-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact373 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact374 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact373 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact375 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact86 fact374 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact376 : FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic12 _ _ fact375 («conditional_rule.open-extension-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact377 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have h639 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h639
  have h638 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h639
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h638
  have h640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h640
  have _h637 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact378 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact379 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h645 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h645
  have _h644 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h645
    exact (inferInstance))
  have _h646 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact378 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact380 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact379 («conditional_rule.open-extension-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact381 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact382 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h652 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h652
  have _h651 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h652
    exact (inferInstance))
  have _h653 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ _ _ fact381 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact383 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact382 («conditional_rule.open-extension-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact384 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact85 fact373 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact385 : SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic12 _ _ fact384 («conditional_rule.open-extension-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact386 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h663 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h663
  have _h662 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h663
    exact (inferInstance))
  have _h664 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ fact62 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact387 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact386 («conditional_rule.open-extension-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact388 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact389 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact88 fact388 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact390 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic12 _ _ fact389 («conditional_rule.open-extension-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact391 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact347 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact392 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact90 fact391 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact393 : T0Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic12 _ _ fact392 («conditional_rule.open-extension-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact394 : ¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have h682 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h682
  have h681 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h682
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h681
  have h683 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h683
  have _h680 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact395 : ¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have h688 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h688
  have h687 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h688
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h687
  have h689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h689
  have _h686 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact396 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h694 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h694
  have _h693 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h694
    exact (inferInstance))
  have _h695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ _ _ _ fact61 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic37 _ _ fact396 («conditional_rule.open-extension-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact398 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have h701 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h701
  have h700 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h701
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h700
  have h702 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h702
  have _h699 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  propLogic38 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact399 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h706 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h707 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact147 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact400 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact399 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact401 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h712 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h713 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact151 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact402 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact401 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact403 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h718 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h719 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact150 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact404 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact403 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact405 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact406 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h724 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h725 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic61 _ _ _ _ _ fact405 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact407 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact406 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact408 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact409 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h732 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h733 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact157 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact410 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact409 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact411 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h738 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h739 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact155 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact412 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact411 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact413 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact414 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact413 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact415 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact416 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic50 _ _ _ fact414 fact415 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact417 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h748 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h749 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic55 _ _ _ fact416 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact418 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact417 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact419 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact420 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact419 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact421 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic15 _ _ _ fact420 fact158 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact422 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact421 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact423 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h760 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h761 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact159 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact424 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact423 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact425 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h766 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic33 _ _ fact146 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact426 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact425 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact427 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h771 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h772 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic56 _ _ _ fact156 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact428 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact427 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact429 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h777 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h778 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact162 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact429 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact431 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact419 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact432 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact433 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact434 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact435 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact431 fact434 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact436 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h791 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h792 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic58 _ _ _ _ _ fact435 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact436 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact438 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h797 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic33 _ _ fact149 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact439 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact438 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact440 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h802 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h803 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact164 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact441 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact440 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact442 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h808 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h809 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ fact165 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact443 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact442 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact444 : T0Space TopologyByExample.Telophase :=
  propLogic3 _ _ fact419 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact445 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic15 _ _ _ fact444 fact166 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact446 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic12 _ _ fact445 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact447 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h820 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h821 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic64 _ _ _ _ _ fact160 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact448 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) :=
  propLogic37 _ _ fact447 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))
theorem fact449 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact450 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact451 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic9 _ _ _ fact449 fact450 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact452 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h828 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h829 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h828
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h829
  have _h827 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h828
    let h_nonempty := h829
    exact (inferInstance))
  have _h830 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ fact451 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact453 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact454 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact455 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact456 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact454 fact455 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact457 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h839 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h839
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact458 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact455 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact459 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact458 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact460 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact461 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic24 _ _ _ fact458 fact460 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact462 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact461 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact463 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have h849 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h850 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h849
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h850
  have _h848 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h849
    let h_nonempty := h850
    exact (inferInstance))
  have _h851 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ _ _ _ _ fact457 fact459 fact462 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact464 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact465 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact464 fact458 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact466 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact467 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact468 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact466 fact467 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact469 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ fact468 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
theorem fact470 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h863 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h863
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact471 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact472 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact470 fact471 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact473 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact474 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact455 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact475 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact473 fact474 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact476 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact477 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact476 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact478 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact459 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact479 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact477 fact478 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact480 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h884 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h884
  have h885 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h884
    let h_countable_bounded := h885
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact481 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact482 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h888 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h889 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h888
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h889
  have _h887 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h888
    let h_nonempty := h889
    exact (inferInstance))
  have _h890 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ fact481 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact483 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact484 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h894 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h895 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h894
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h895
  have _h893 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h894
    let h_nonempty := h895
    exact (inferInstance))
  have _h896 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ fact483 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact485 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact486 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact487 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h902 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h903 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h902
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h903
  have _h901 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h902
    let h_nonempty := h903
    exact (inferInstance))
  have _h904 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ fact486 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact488 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact453 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact489 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact490 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic62 _ _ _ fact489 fact458 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact491 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact492 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact488 fact491 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact493 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ _ fact493 fact483 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact495 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact496 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h921 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h922 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h921
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h922
  have _h920 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h921
    let h_nonempty := h922
    exact (inferInstance))
  have _h923 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic42 _ _ _ fact495 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact497 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact476 fact459 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact498 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h929 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h930 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h929
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h930
  have _h928 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h929
    let h_nonempty := h930
    exact (inferInstance))
  have _h931 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic45 _ _ _ _ _ fact485 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact499 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact500 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h936 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic33 _ _ fact499 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact501 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact494 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact502 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h942 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h943 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h942
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h943
  have _h941 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h942
    let h_nonempty := h943
    exact (inferInstance))
  have _h944 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ fact501 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact503 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h948 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h949 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h948
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h949
  have _h947 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h948
    let h_nonempty := h949
    exact (inferInstance))
  have _h950 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic46 _ _ _ fact450 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact504 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic14 _ _ _ fact493 fact449 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact505 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact483 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact506 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h958 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h959 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h958
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h959
  have _h957 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h958
    let h_nonempty := h959
    exact (inferInstance))
  have _h960 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ fact505 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact507 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact505 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact508 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h966 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h967 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h966
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h967
  have _h965 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h966
    let h_nonempty := h967
    exact (inferInstance))
  have _h968 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ fact507 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact509 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h972 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h973 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h972
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h973
  have _h971 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h972
    let h_nonempty := h973
    exact (inferInstance))
  have _h974 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic45 _ _ _ _ _ fact494 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact510 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact511 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact510 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact512 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact511 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact513 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact499 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact514 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ _ fact512 fact513 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact515 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact514 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact516 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have h989 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h990 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h989
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h990
  have _h988 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h989
    let h_nonempty := h990
    exact (inferInstance))
  have _h991 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic43 _ _ _ fact515 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact517 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact518 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact71 fact517 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact519 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact520 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact72 fact519 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact521 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact519 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact522 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact523 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact79 fact522 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact524 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact525 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1007 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1007
  have _h1006 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1007
    exact (inferInstance))
  have _h1008 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ _ fact524 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact526 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact78 fact521 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact527 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact59 fact347 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact528 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact529 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1018 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1018
  have _h1017 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1018
    exact (inferInstance))
  have _h1019 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact528 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact530 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1023 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1023
  have _h1022 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1023
    exact (inferInstance))
  have _h1024 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact348 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact531 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1028 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1029 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1028
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1029
  have h1030 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1028
    let h_uncountable := h1029
    exact (inferInstance))
  let : Infinite ℝ := h1030
  have _h1027 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1028
    let h_uncountable := h1029
    let h_infinite := h1030
    exact (inferInstance))
  have _h1031 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact350 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact532 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1035 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1036 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1035
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1036
  have h1037 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1035
    let h_uncountable := h1036
    exact (inferInstance))
  let : Infinite ℝ := h1037
  have _h1034 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1035
    let h_uncountable := h1036
    let h_infinite := h1037
    exact (inferInstance))
  have _h1038 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact354 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact533 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact534 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact535 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact534 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact536 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have h1044 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1045 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1044
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1045
  have h1046 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1044
    let h_uncountable := h1045
    exact (inferInstance))
  let : Infinite ℝ := h1046
  have _h1043 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1044
    let h_uncountable := h1045
    let h_infinite := h1046
    exact (inferInstance))
  have _h1047 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic47 _ _ _ _ _ _ _ fact533 fact521 fact535 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact537 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1051 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1052 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1051
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1052
  have h1053 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1051
    let h_uncountable := h1052
    exact (inferInstance))
  let : Infinite ℝ := h1053
  have _h1050 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1051
    let h_uncountable := h1052
    let h_infinite := h1053
    exact (inferInstance))
  have _h1054 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact353 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact538 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1058 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1059 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1058
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1059
  have h1060 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1058
    let h_uncountable := h1059
    exact (inferInstance))
  let : Infinite ℝ := h1060
  have _h1057 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1058
    let h_uncountable := h1059
    let h_infinite := h1060
    exact (inferInstance))
  have _h1061 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ _ _ fact361 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact539 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact540 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact539 fact517 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact541 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact542 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact543 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact542 fact519 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact544 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact545 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact544 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact546 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact545 fact522 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact547 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1078 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1079 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1078
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1079
  have h1080 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1078
    let h_uncountable := h1079
    exact (inferInstance))
  let : Infinite ℝ := h1080
  have _h1077 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1078
    let h_uncountable := h1079
    let h_infinite := h1080
    exact (inferInstance))
  have _h1081 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact364 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact548 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact549 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact548 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact550 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact549 fact367 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact551 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1090 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1091 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1090
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1091
  have h1092 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1090
    let h_uncountable := h1091
    exact (inferInstance))
  let : Infinite ℝ := h1092
  have _h1089 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1090
    let h_uncountable := h1091
    let h_infinite := h1092
    exact (inferInstance))
  have _h1093 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact370 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact552 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1097 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1098 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1097
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1098
  (by
    let X := ℝ
    let h_continuum := h1097
    let h_uncountable := h1098
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact553 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1099 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic33 _ _ fact552 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact554 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1103 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1104 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1103
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1104
  have h1105 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1103
    let h_uncountable := h1104
    exact (inferInstance))
  let : Infinite ℝ := h1105
  have _h1102 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1103
    let h_uncountable := h1104
    let h_infinite := h1105
    exact (inferInstance))
  have _h1106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic48 _ _ _ fact524 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact555 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact544 fact521 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact556 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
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
  have _h1111 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1112
    let h_uncountable := h1113
    let h_infinite := h1114
    exact (inferInstance))
  have _h1115 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact378 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact557 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1119 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1120 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1119
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1120
  have h1121 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1119
    let h_uncountable := h1120
    exact (inferInstance))
  let : Infinite ℝ := h1121
  have _h1118 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1119
    let h_uncountable := h1120
    let h_infinite := h1121
    exact (inferInstance))
  have _h1122 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic49 _ _ _ _ _ fact381 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact558 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact559 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1127 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic33 _ _ fact558 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact560 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact561 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact560 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact562 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1133 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1134 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1133
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1134
  have h1135 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1133
    let h_uncountable := h1134
    exact (inferInstance))
  let : Infinite ℝ := h1135
  have _h1132 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1133
    let h_uncountable := h1134
    let h_infinite := h1135
    exact (inferInstance))
  have _h1136 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ fact561 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact563 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact548 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact564 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact563 fact388 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact565 : T0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact548 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact566 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact565 fact391 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact567 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic14 _ _ _ fact548 fact347 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact568 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1150 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1151 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1150
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1151
  have h1152 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1150
    let h_uncountable := h1151
    exact (inferInstance))
  let : Infinite ℝ := h1152
  have _h1149 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1150
    let h_uncountable := h1151
    let h_infinite := h1152
    exact (inferInstance))
  have _h1153 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact528 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact569 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1157 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1158 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1157
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1158
  have h1159 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1157
    let h_uncountable := h1158
    exact (inferInstance))
  let : Infinite ℝ := h1159
  have _h1156 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1157
    let h_uncountable := h1158
    let h_infinite := h1159
    exact (inferInstance))
  have _h1160 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ _ _ _ fact560 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact570 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h1164 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1165 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1164
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1165
  have h1166 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1164
    let h_uncountable := h1165
    exact (inferInstance))
  let : Infinite ℝ := h1166
  have _h1163 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1164
    let h_uncountable := h1165
    let h_infinite := h1166
    exact (inferInstance))
  have _h1167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ fact348 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact571 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1170 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1171 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ _ _ fact361 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact572 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact573 : CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic15 _ _ _ fact572 fact517 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact574 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact575 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact576 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact577 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact576 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact578 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact577 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact579 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact580 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact581 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic25 _ _ _ fact578 fact580 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact582 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ _ fact575 fact581 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact583 : ¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1188 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1189 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact582 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact584 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact572 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact585 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic14 _ _ _ fact574 fact584 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact586 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic14 _ _ _ fact585 fact584 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact587 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact588 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic15 _ _ _ fact587 fact522 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact589 : ¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1202 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1203 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ fact364 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact590 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact574 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact591 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact590 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact592 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic15 _ _ _ fact591 fact367 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact593 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact594 : FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic15 _ _ _ fact593 fact374 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact595 : LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic15 _ _ _ fact586 fact521 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact596 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1216 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ fact378 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact597 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact598 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact597 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact599 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1222 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic33 _ _ fact598 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact600 : T0Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact590 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact601 : T0Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic15 _ _ _ fact600 fact391 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact602 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact603 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact602 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact604 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact605 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact604 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact606 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact604 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact607 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact606 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact608 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact609 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic24 _ _ _ fact607 fact608 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact610 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact609 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact611 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1241 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1242 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic47 _ _ _ _ _ _ _ fact603 fact605 fact610 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact612 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact613 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact612 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact614 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact613 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact615 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact614 fact607 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact616 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact617 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1251 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ _ _ fact616 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact618 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact619 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact618 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact620 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact619 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact621 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1259 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1260 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact620 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact622 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact613 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact623 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact606 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact624 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact622 fact623 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact625 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact612 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact626 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact625 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact627 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact605 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact628 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact626 fact627 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact629 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact630 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact631 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact629 fact630 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact632 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact633 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact632 fact608 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact634 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact620 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact635 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1283 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1284 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact634 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact636 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact612 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact637 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact604 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact638 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact636 fact637 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact639 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact640 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact618 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact641 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact640 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact642 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact639 fact641 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact643 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic66 _ _ _ fact622 fact642 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact644 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1301 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1302 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic42 _ _ _ fact643 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact645 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact625 fact605 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact646 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact620 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact647 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1309 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1310 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact646 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact648 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic24 _ _ _ fact615 fact633 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact649 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic24 _ _ _ fact629 fact636 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact650 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic24 _ _ _ fact630 fact637 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact651 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact649 fact650 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact652 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic24 _ _ _ fact614 fact632 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact653 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact652 fact609 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact654 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact602 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact655 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ _ fact654 fact612 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact656 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact657 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ _ fact656 fact604 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact658 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact655 fact657 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact659 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic14 _ _ _ fact654 fact656 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact660 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact661 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact662 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact639 fact661 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact663 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic50 _ _ _ fact602 fact662 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact664 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1341 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1342 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact663 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact665 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact666 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic24 _ _ _ fact639 fact629 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact667 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic23 _ _ _ fact666 fact640 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact668 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact665 fact667 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact669 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1351 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1352 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact668 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact670 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact671 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1357 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1358 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ fact642 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact672 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact673 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact674 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact673 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact675 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact673 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact676 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ _ fact674 fact675 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact677 : AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact672 fact676 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact678 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact672 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact679 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact680 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact678 fact679 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact681 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact682 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact681 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact683 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact673 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact684 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact683 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact685 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact673 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact686 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ _ fact684 fact685 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact687 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact683 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact688 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact687 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact689 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact688 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact690 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1392 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1394 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1394
  have h1395 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1394
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1395
  have _h1393 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1394
    let h_infinite := h1395
    exact (inferInstance))
  propLogic47 _ _ _ _ _ _ _ fact682 fact686 fact689 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact691 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact692 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact679 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact693 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact691 fact692 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact694 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact695 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1404 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1406 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1406
  have h1407 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1406
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1407
  have _h1405 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1406
    let h_infinite := h1407
    exact (inferInstance))
  propLogic60 _ _ _ _ _ fact694 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact696 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1412 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1412
  have h1413 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1412
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1413
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1412
    let h_infinite := h1413
    exact (Infinite.not_finite))
theorem fact697 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact673 fact696 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact698 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1415 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1417 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1417
  have h1418 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1417
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1418
  have _h1416 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1417
    let h_infinite := h1418
    exact (inferInstance))
  propLogic46 _ _ _ fact697 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact699 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact678 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact700 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact679 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact701 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact699 fact700 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact702 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact672 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact703 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact702 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact704 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact686 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact705 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact703 fact704 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact706 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1436 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1436
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1436
    exact (not_countable))
theorem fact707 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1437 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1439 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1439
  have h1440 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1439
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1440
  have _h1438 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1439
    let h_infinite := h1440
    exact (inferInstance))
  propLogic46 _ _ _ fact706 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact708 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact709 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact687 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact710 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact711 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact708 fact710 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact712 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1449 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1451 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1451
  have h1452 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1451
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1452
  have _h1450 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1451
    let h_infinite := h1452
    exact (inferInstance))
  propLogic46 _ _ _ fact696 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact713 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact672 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact714 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact683 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact715 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact713 fact714 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact716 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact694 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact717 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1463 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1465 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1465
  have h1466 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1465
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1466
  have _h1464 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1465
    let h_infinite := h1466
    exact (inferInstance))
  propLogic42 _ _ _ fact716 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact718 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact702 fact686 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact697 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact720 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1473 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1475 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1475
  have h1476 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1475
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1476
  have _h1474 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1475
    let h_infinite := h1476
    exact (inferInstance))
  propLogic46 _ _ _ fact719 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact721 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact693 fact711 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact722 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact673 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact723 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact722 fact706 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact724 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1485 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic33 _ _ fact723 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact725 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic24 _ _ _ fact691 fact708 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact726 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact687 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact727 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact725 fact726 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact728 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact681 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact729 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ _ fact728 fact672 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact730 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact722 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact731 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ _ fact730 fact676 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact732 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact729 fact731 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact733 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact728 fact730 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact734 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact735 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact736 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact737 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact736 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact738 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic44 _ _ _ _ fact734 fact735 fact737 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact739 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1510 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1512 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1512
  have h1513 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1512
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1513
  have _h1511 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1512
    let h_infinite := h1513
    exact (inferInstance))
  propLogic43 _ _ _ fact738 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact740 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact741 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1518 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1520 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1520
  have h1521 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1520
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1521
  have _h1519 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1520
    let h_infinite := h1521
    exact (inferInstance))
  propLogic43 _ _ _ fact740 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact742 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact727 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact743 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact744 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact745 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic25 _ _ _ fact744 fact737 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact746 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1530 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have h1532 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1532
  have h1533 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1532
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1533
  have _h1531 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1532
    let h_infinite := h1533
    exact (inferInstance))
  propLogic43 _ _ _ fact745 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact747 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact748 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact747 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact749 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact748 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact750 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact751 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact750 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact752 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h1542 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1543 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ _ _ fact682 fact749 fact751 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact753 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1546 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1547 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic60 _ _ _ _ _ fact694 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact754 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic14 _ _ _ fact699 fact748 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact755 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact749 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact756 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic14 _ _ _ fact703 fact755 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact757 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact758 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic14 _ _ _ fact757 fact751 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact759 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic14 _ _ _ fact708 fact758 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact760 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact761 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1560 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic33 _ _ fact760 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact762 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1563 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1564 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic42 _ _ _ fact716 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact763 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic14 _ _ _ fact702 fact749 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact764 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic14 _ _ _ fact725 fact750 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact765 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact766 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1571 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1572 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic46 _ _ _ fact765 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact767 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic14 _ _ _ fact728 fact757 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact768 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1577 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1578 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic43 _ _ _ fact738 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact769 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1581 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1582 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic43 _ _ _ fact740 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact770 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact764 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
theorem fact771 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1587 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1588 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic43 _ _ _ fact745 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact772 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1591 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1592 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ fact434 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact773 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1595 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1596 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ fact433 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact774 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1599 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1600 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic63 _ _ _ _ _ _ _ fact248 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact775 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact431 fact434 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact776 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1605 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1606 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ fact775 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact777 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1609 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1610 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic61 _ _ _ _ _ fact405 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact778 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact779 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact778 fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact780 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1615 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1616 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ fact432 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact781 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact782 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact781 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact783 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact782 fact255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact784 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1623 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1624 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ fact416 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact785 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1627 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1628 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact257 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact786 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact787 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic3 _ _ fact786 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact788 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact787 fact259 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact789 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1635 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1636 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ fact260 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact790 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact781 fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact791 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1641 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1642 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic58 _ _ _ _ _ fact435 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact792 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1645 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1646 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact265 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact793 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact431 fact266 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact794 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact444 fact263 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact795 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1653 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1654 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact267 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact796 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1657 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1658 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact268 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact797 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1661 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1662 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic64 _ _ _ _ _ fact264 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact798 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1665 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1666 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic63 _ _ _ _ _ _ _ fact248 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact799 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact800 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1669 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1670 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic61 _ _ _ _ _ fact799 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact801 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact802 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact801 fact252 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact803 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact804 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact805 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic15 _ _ _ fact803 fact804 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact806 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact805 fact256 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact807 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1679 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1680 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact257 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact808 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1683 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1684 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic56 _ _ _ fact260 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact809 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact810 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact811 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact812 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact811 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact813 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic17 _ _ _ fact809 fact812 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact814 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact810 fact813 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact815 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1695 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1696 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic58 _ _ _ _ _ fact814 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact816 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1699 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1700 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact265 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact817 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact810 fact266 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact818 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact819 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic15 _ _ _ fact818 fact263 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact820 : ¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1709 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1710 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact267 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact821 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1713 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1714 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact268 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact822 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1717 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1718 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic64 _ _ _ _ _ fact264 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact823 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h1721 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1722 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic57 _ _ _ fact270 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact824 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact825 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic4 _ _ fact824 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact826 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic4 _ _ fact825 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact827 : Countable ℚ := inferInstance
theorem fact828 : SigmaCompactSpace ℚ :=
  propLogic4 _ _ fact827 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact829 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact830 : T2Space ℚ :=
  propLogic4 _ _ fact829 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact831 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact832 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact833 : ¬(BaireSpace ℚ) :=
  propLogic81 _ _ _ _ _ fact826 fact828 fact830 fact832 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact834 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1737 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1738 : Nonempty ℚ := inferInstance
  propLogic82 _ _ _ _ _ _ _ fact833 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact835 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1741 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1742 : Nonempty ℚ := inferInstance
  propLogic60 _ _ _ _ _ fact799 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact836 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic14 _ _ _ fact805 fact827 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact837 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact838 : T1Space ℚ :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact839 : TopologyByExample.DSpace ℚ :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact840 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic14 _ _ _ fact837 fact839 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact841 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact799 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact842 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1757 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1758 : Nonempty ℚ := inferInstance
  propLogic42 _ _ _ fact841 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact843 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact844 : TopologyByExample.SoberSpace ℚ :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact845 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic14 _ _ _ fact843 fact844 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact846 : TopologyByExample.TDSpace ℚ :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact847 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic14 _ _ _ fact810 fact846 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact848 : T0Space ℚ :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact849 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic14 _ _ _ fact818 fact848 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact850 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic14 _ _ _ fact809 fact838 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact851 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact852 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1775 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1776 : Nonempty ℚ := inferInstance
  propLogic43 _ _ _ fact851 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact853 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic4 _ _ fact845 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
theorem fact854 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact851 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact855 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ _ fact818 fact854 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact856 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1785 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1786 : Nonempty ℚ := inferInstance
  propLogic43 _ _ _ fact855 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact857 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic0 _ _ fact832 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact858 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic0 _ _ fact832 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact859 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic0 _ _ fact858 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact860 : TopologyByExample.KCSpace ℚ :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact861 : TopologyByExample.CoherentSpace ℚ :=
  propLogic3 _ _ fact860 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact862 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact863 : ¬(PrespectralSpace ℚ) :=
  propLogic0 _ _ fact832 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact864 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact865 : ParacompactSpace ℚ :=
  propLogic4 _ _ fact829 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact866 : NormalSpace ℚ :=
  propLogic14 _ _ _ fact865 fact830 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact867 : RegularSpace ℚ :=
  propLogic4 _ _ fact829 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact868 : R0Space ℚ :=
  propLogic3 _ _ fact867 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact869 : CompletelyRegularSpace ℚ :=
  propLogic14 _ _ _ fact866 fact868 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact870 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic9 _ _ _ fact844 fact832 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact871 : ¬(Finite ℚ) :=
  propLogic1 _ _ fact864 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact872 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact873 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic1 _ _ fact862 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact874 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic10 _ _ _ fact846 fact857 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℚ)))
theorem fact875 : SecondCountableTopology ℚ :=
  propLogic24 _ _ _ fact827 fact872 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact876 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact877 : ZeroDimensionalSpace ℚ :=
  propLogic62 _ _ _ fact827 fact869 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact878 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact879 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact880 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic9 _ _ _ fact878 fact879 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact881 : ¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact880 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact882 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact883 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact882 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact884 : ¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact883 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact885 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact673 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact886 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact885 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact887 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact888 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact886 fact887 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact889 : ¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact882 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact890 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic55 _ _ _ fact697 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact891 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact892 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact893 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact892 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact894 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact895 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact704 fact894 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact896 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic55 _ _ _ fact706 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact897 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic55 _ _ _ fact696 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact898 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact899 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact898 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact900 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact714 fact899 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact901 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact902 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic10 _ _ _ fact891 fact901 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact903 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact902 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact904 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact686 fact893 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact905 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic55 _ _ _ fact719 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact906 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic24 _ _ _ fact692 fact710 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact907 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact908 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact906 fact907 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact909 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic55 _ _ _ fact723 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact910 : ¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact879 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact911 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact730 fact878 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact912 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact879 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact913 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact912 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact914 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact912 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact915 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact914 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact916 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact914 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact917 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic6 _ _ _ fact878 fact916 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact918 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic57 _ _ _ fact917 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact919 : T2Space TopologyByExample.MisraE0 := inferInstance
theorem fact920 : T1Space TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact919 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem fact921 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem fact922 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact923 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact922 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
theorem fact924 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic17 _ _ _ fact920 fact923 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact925 : ¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact924 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact926 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact919 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem fact927 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
theorem fact928 : T0Space TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact927 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
theorem fact929 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
theorem fact930 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact929 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact931 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic6 _ _ _ fact928 fact930 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
theorem fact932 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ _ fact926 fact931 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
theorem fact933 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
theorem fact934 : ¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact933 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact935 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraE0)))
theorem fact936 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic10 _ _ _ fact935 fact924 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact937 : ¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact936 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact938 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1926 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h1927 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ _ _ fact361 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact939 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic57 _ _ _ fact938 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact940 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact921 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact941 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
theorem fact942 : ¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact941 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact943 : ¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact932 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact944 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic3 _ _ fact919 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
theorem fact945 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ _ fact928 fact929 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact946 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic26 _ _ _ fact919 fact945 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
theorem fact947 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact946 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact948 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic9 _ _ _ fact944 fact947 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
theorem fact949 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact948 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact950 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
theorem fact951 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact950 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
theorem fact952 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact951 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact953 : ¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact952 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact954 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact955 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1958 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h1959 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact954 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact956 : ¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic57 _ _ _ fact955 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact957 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact950 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraE0)))
theorem fact958 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic83 _ _ _ fact919 fact957 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraE0)))
theorem fact959 : ¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact960 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem fact961 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic84 _ _ _ _ fact960 fact920 fact923 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact962 : ¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact961 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact963 : ¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact947 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact964 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact941 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
theorem fact965 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact964 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact966 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic10 _ _ _ fact935 fact924 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
theorem fact967 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact966 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact968 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic0 _ _ fact951 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
theorem fact969 : ¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic55 _ _ _ fact968 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact970 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact971 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic26 _ _ _ fact970 fact954 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact972 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact971 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact973 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1992 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h1993 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact972 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact974 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic57 _ _ _ fact973 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact975 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact976 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1998 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h1999 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact975 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact977 : ¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic57 _ _ _ fact976 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact978 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic15 _ _ _ fact970 fact391 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact979 : T0Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic70 _ _ _ fact928 fact978 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact980 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2008 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  have _h2009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic58 _ _ _ _ _ fact971 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact981 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic57 _ _ _ fact980 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact982 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact983 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic70 _ _ _ fact982 fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact984 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic57 _ _ _ fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact985 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic57 _ _ _ fact698 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact986 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact987 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact986 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact988 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic70 _ _ _ fact987 fact701 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact989 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact990 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact989 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact991 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact990 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact992 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic70 _ _ _ fact991 fact705 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact993 : ¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic57 _ _ _ fact707 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact994 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact995 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact994 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact996 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact997 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact996 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact998 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact989 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact999 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic70 _ _ _ fact998 fact715 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1000 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic10 _ _ _ fact986 fact996 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1001 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1000 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1002 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic70 _ _ _ fact990 fact718 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic57 _ _ _ fact720 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1004 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1005 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic70 _ _ _ fact1004 fact721 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1006 : ¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic57 _ _ _ fact724 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1007 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1008 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic26 _ _ _ fact1007 fact994 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1009 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1008 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1010 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1009 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1011 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic70 _ _ _ fact1007 fact733 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1012 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1013 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1012 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1014 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1012 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1015 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1014 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1016 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1008 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1017 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1014 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1018 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic6 _ _ _ fact1007 fact1017 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1019 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1018 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1020 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2074 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2075 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic57 _ _ _ fact451 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1021 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact1020 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1022 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact678 fact455 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1023 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact247 fact1022 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1024 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1025 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact691 fact458 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1026 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact249 fact1025 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1027 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2090 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2091 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic61 _ _ _ _ _ fact694 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1028 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact1027 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1029 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1030 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact1029 fact471 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1031 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact252 fact1030 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1032 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact699 fact474 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1033 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact253 fact1032 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1034 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact703 fact478 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1035 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact255 fact1034 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1036 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact734 fact489 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1037 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact256 fact1036 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1038 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact257 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1039 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact713 fact491 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1040 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact259 fact1039 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1041 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact260 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1042 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact702 fact459 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1043 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact254 fact1042 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1044 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact708 fact460 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1045 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic24 _ _ _ fact1025 fact1044 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1046 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact261 fact1045 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1047 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic24 _ _ _ fact734 fact713 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1048 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact1047 fact490 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1049 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact262 fact1048 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1050 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact265 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1051 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2138 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2139 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic57 _ _ _ fact450 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1052 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic57 _ _ _ fact1051 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1053 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic15 _ _ _ fact728 fact449 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1054 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic70 _ _ _ fact263 fact1053 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1055 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact267 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1056 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact268 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1057 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact264 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1058 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact270 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1059 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact1060 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact1059 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1061 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2158 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2159 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic57 _ _ _ fact1060 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1062 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic57 _ _ _ fact1061 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1063 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1064 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic15 _ _ _ fact678 fact1063 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1065 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic70 _ _ _ fact247 fact1064 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1066 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1067 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact1063 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1068 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic15 _ _ _ fact691 fact1067 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1069 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic70 _ _ _ fact249 fact1068 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1070 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2176 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2177 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic61 _ _ _ _ _ fact694 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1071 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic57 _ _ _ fact1070 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1072 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact1063 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1073 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic15 _ _ _ fact699 fact1072 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1074 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic70 _ _ _ fact253 fact1073 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1075 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact1067 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1076 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact1075 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1077 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic15 _ _ _ fact703 fact1076 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1078 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic70 _ _ _ fact255 fact1077 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1079 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact257 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1080 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2198 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic33 _ _ fact1059 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1081 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic57 _ _ _ fact1080 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1082 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact260 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1083 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic15 _ _ _ fact702 fact1075 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1084 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic70 _ _ _ fact254 fact1083 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1085 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1086 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic15 _ _ _ fact708 fact1085 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1087 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic24 _ _ _ fact1068 fact1086 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1088 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic70 _ _ _ fact261 fact1087 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1089 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact265 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1090 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact1091 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2217 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2218 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic57 _ _ _ fact1090 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1092 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic57 _ _ _ fact1091 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1093 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1094 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic15 _ _ _ fact728 fact1093 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1095 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic70 _ _ _ fact263 fact1094 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1096 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact267 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1097 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact268 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1098 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact264 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1099 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact270 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1100 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact880 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1101 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact883 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1102 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1103 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact882 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1104 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1105 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact251 fact1104 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1106 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1107 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact252 fact1106 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1108 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact253 fact892 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1109 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact255 fact894 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1110 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact257 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1111 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact259 fact899 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1112 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact254 fact893 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1113 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact261 fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1114 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact262 fact898 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1115 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact265 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1116 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact879 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1117 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact263 fact878 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1118 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact264 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1119 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact1120 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1121 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic59 _ _ _ _ fact970 fact1119 fact1120 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1122 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1121 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1123 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1124 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact1123 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1125 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1124 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1126 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact1127 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1126 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1128 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact882 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1129 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1130 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1129 fact1104 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1131 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1132 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1131 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1133 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1134 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1135 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact1134 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1136 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact1135 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1137 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1136 fact894 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1138 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact954 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1139 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact1119 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1140 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1139 fact899 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1141 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1135 fact893 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1142 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1143 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1142 fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1144 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact972 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1145 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact975 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1146 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact970 fact878 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1147 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact971 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1148 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1149 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1150 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1149 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
