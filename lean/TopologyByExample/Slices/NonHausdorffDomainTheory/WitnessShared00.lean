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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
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
public import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.FullNormality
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
public import TopologyByExample.Theorems.Metacompactness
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
theorem fact0 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem fact1 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
theorem fact2 : ¬(AlexandrovDiscrete TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact3 : Countable TopologyByExample.ArensSpace := inferInstance
theorem fact4 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact5 : ¬(TopologyByExample.CSpace TopologyByExample.ArensSpace) :=
  propLogic2 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact6 : ¬(TopologyByExample.BSpace TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ArensSpace)))
theorem fact7 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact8 : BaireSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensSpace)))
theorem fact9 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact10 : T0Space TopologyByExample.ArensSpace :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact11 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic5 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem fact12 : T2Space TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem fact13 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
theorem fact14 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem fact15 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact16 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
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
  have h24 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic6 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact16 fact1 h27
  exact h24
theorem fact18 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic7 _ _ _ _ fact12 fact3 fact17 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact19 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic8 _ _ _ _ fact3 fact12 fact4 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact20 : ¬(PrespectralSpace TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact21 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensSpace)))
theorem fact22 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) :=
  propLogic9 _ _ _ fact21 fact19 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact23 : T1Space TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact24 : TopologyByExample.DSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ArensSpace)))
theorem fact25 : ¬(Finite TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact26 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact27 : TopologyByExample.TDSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ArensSpace)))
theorem fact28 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace) :=
  propLogic10 _ _ _ fact27 fact2 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ArensSpace)))
theorem fact29 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ArensSpace)))
theorem fact30 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact31 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact32 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact33 : RegularSpace Circle :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact34 : BaireSpace Circle :=
  propLogic11 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact35 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact36 : ¬(DiscreteTopology Circle) :=
  propLogic12 _ _ _ fact30 fact35 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
theorem fact37 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact38 : ¬(Countable Circle) :=
  propLogic13 _ _ _ fact36 fact37 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact39 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact40 : T2Space Circle :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact41 : T1Space Circle :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact42 : TopologyByExample.DSpace Circle :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact43 : TopologyByExample.KCSpace Circle :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact44 : LocallyCompactSpace Circle :=
  propLogic14 _ _ _ fact39 fact30 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact45 : TopologyByExample.SoberSpace Circle :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact46 : TopologyByExample.TDSpace Circle :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact47 : T0Space Circle :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Circle)))
theorem fact48 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact49 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact50 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact51 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h83 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h84 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h83
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h83
    let h_countable_bounded := h84
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact52 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact53 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h86 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h86
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact54 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact55 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact56 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact57 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact58 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h96 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h96
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h96
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact59 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic15 _ _ _ _ fact57 fact49 fact58 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact60 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact61 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h100 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h100
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact62 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic16 _ _ _ fact57 fact61 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact63 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact64 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic17 _ _ _ fact57 fact60 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact65 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact66 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact67 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact68 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact69 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ _ fact57 fact49 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact70 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact71 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact72 : ¬(TotallySeparatedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact73 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic6 _ _ _ fact57 fact72 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact74 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact75 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact76 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact77 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic16 _ _ _ fact74 fact76 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact78 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact79 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact80 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact81 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact82 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact83 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact84 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic18 _ _ _ fact83 fact74 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact85 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact86 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact87 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact88 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact89 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic19 _ _ _ _ fact82 fact85 fact88 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact90 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact91 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact89 fact90 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact92 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact93 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic18 _ _ _ fact78 fact74 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact94 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact95 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact96 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact97 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ _ fact84 fact87 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact98 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact99 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact100 : PreconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact101 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact102 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact101 fact79 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact103 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact104 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact105 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic18 _ _ _ fact78 fact74 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact106 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact105 fact76 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact107 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact108 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact109 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic23 _ _ _ fact83 fact74 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact110 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact109 fact76 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact111 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact112 : ¬(TotallyDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ _ fact100 fact76 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact113 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ _ fact74 fact112 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact114 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact115 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic10 _ _ _ fact114 fact77 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact116 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact117 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact118 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact119 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact120 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact121 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic6 _ _ _ fact118 fact120 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact122 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact123 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact124 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic9 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact125 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact126 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact127 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact128 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact129 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic23 _ _ _ fact126 fact128 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact130 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact131 : BaireSpace TopologyByExample.NatTopScottSpace :=
  propLogic11 _ _ _ fact127 fact130 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact132 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact133 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact134 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact135 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact136 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact137 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact138 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact139 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic14 _ _ _ fact137 fact126 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact140 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact141 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic10 _ _ _ fact132 fact138 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact142 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic23 _ _ _ fact126 fact128 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact143 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact144 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact145 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact146 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic6 _ _ _ fact122 fact145 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact147 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact148 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact149 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact150 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact151 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact152 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact153 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact154 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact155 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact156 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact157 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact158 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact159 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact160 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact161 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic23 _ _ _ fact155 fact158 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact162 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic23 _ _ _ fact149 fact156 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact163 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact164 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ _ fact163 fact147 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact165 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact166 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact167 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact166 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact168 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact169 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic6 _ _ _ fact163 fact167 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact170 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact171 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h271 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h270 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact170 h271
    exact h270
theorem fact172 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact173 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact174 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact175 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact176 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact172 fact175 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact177 : TopologyByExample.TDSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOne)))
theorem fact178 : ¬(TopologyByExample.CSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact177 fact176 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact179 : ¬(TopologyByExample.BSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOne)))
theorem fact180 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact181 : BaireSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OmegaOne)))
theorem fact182 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact183 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne)))
theorem fact184 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact185 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic23 _ _ _ fact180 fact172 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact186 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact187 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic25 _ _ _ _ fact171 fact185 fact186 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact188 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact171 fact186 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact189 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact188 fact186 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact190 : PrespectralSpace TopologyByExample.OmegaOne :=
  propLogic26 _ _ _ fact187 fact189 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
theorem fact191 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact192 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact193 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact194 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact195 : TopologyByExample.DSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OmegaOne)))
theorem fact196 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact197 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact198 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact199 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact177 fact176 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OmegaOne)))
theorem fact200 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact201 : TopologyByExample.SoberSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OmegaOne)))
theorem fact202 : T0Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact203 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.OmegaOne)))
theorem fact204 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact205 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic27 _ _ fact204 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
theorem fact206 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact207 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact208 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic28 _ _ _ _ _ _ _ _ _ _ fact207 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact209 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact210 : T1Space TopologyByExample.ArensFort :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact211 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact212 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact213 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact214 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic5 _ _ _ fact211 fact213 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact215 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact216 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact217 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact218 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic21 _ _ _ fact214 fact217 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact219 : ¬(CompletelyRegularSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic30 _ _ _ _ fact210 fact218 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.ArensFort)))
theorem fact220 : Countable (OnePoint TopologyByExample.ArensFort) :=
  propLogic27 _ _ fact212 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ArensFort)))
theorem fact221 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic27 _ _ fact210 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact222 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact223 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic31 _ _ fact217 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact224 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact225 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact226 : ¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic31 _ _ fact225 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.ArensFort)))
theorem fact227 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ fact207 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact228 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact229 : T0Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact230 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic27 _ _ fact229 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact231 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic33 _ _ _ fact218 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact232 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ fact207 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact233 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact234 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact235 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact236 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact237 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact238 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic2 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint ℚ)))
theorem fact239 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
theorem fact240 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact241 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact242 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact243 : Countable ℚ := inferInstance
theorem fact244 : SigmaCompactSpace ℚ :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact245 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact246 : T2Space ℚ :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact247 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact248 : ¬(LocallyCompactSpace ℚ) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact249 : ¬(BaireSpace ℚ) :=
  propLogic35 _ _ _ _ _ fact242 fact244 fact246 fact248 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact250 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ fact249 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact251 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic28 _ _ _ _ _ _ _ _ _ _ fact246 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact252 : CompactSpace (OnePoint ℚ) :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact253 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic37 _ _ _ _ _ _ _ _ _ _ fact248 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact254 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact253 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact255 : T1Space ℚ :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact256 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic30 _ _ _ _ fact255 fact247 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem fact257 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ fact246 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact258 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic9 _ _ _ fact257 fact253 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact259 : T1Space (OnePoint ℚ) :=
  propLogic27 _ _ fact255 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact260 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
theorem fact261 : ¬(CompactSpace ℚ) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact262 : ¬(Finite ℚ) :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℚ)))
theorem fact263 : ¬(Finite (OnePoint ℚ)) :=
  propLogic38 _ _ fact262 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
theorem fact264 : FirstCountableTopology ℚ :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact265 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic39 _ _ _ _ _ _ _ _ _ _ fact246 fact264 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic21 _ _ _ fact265 fact263 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (OnePoint ℚ)))
theorem fact267 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
theorem fact268 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic10 _ _ _ fact267 fact235 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
theorem fact269 : T0Space ℚ :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact270 : T0Space (OnePoint ℚ) :=
  propLogic27 _ _ fact269 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact271 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic33 _ _ _ fact247 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact272 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ fact246 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact273 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem fact274 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact275 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact276 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact277 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact276 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact278 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact279 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact278 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact280 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact281 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact282 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact283 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact284 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact285 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact286 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact287 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact281 fact286 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact288 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
theorem fact289 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact290 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h457 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h456 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact288 h457
    exact h456
theorem fact291 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact290 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact292 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact293 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact294 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ fact277 fact285 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact295 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact296 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact297 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact298 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact297 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact299 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact300 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact301 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact302 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact303 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact304 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact305 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact304 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact306 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact307 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact308 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact309 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact310 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact311 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact312 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact313 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact314 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact315 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact316 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic23 _ _ _ fact299 fact307 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact317 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic23 _ _ _ fact306 fact309 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact318 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic23 _ _ _ fact299 fact307 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact319 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact320 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ _ fact319 fact295 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact321 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic40 _ _ _ _ fact306 fact314 fact315 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact322 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact323 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact318 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact324 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic24 _ _ _ fact312 fact315 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact325 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact326 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact327 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact328 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic16 _ _ _ fact325 fact327 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact329 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h508 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h509 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h508
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h509
  have _h507 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h508
    let h_nonempty := h509
    exact (inferInstance))
  have _h510 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact328 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact330 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact331 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact332 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h516 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h517 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h516
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h517
  have _h515 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h516
    let h_nonempty := h517
    exact (inferInstance))
  have _h518 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact331 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact333 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h522 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h522
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact334 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact335 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact336 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact337 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact336 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact338 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have h528 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h529 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h528
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h529
  have _h527 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h528
    let h_nonempty := h529
    exact (inferInstance))
  have _h530 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ fact333 fact335 fact337 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact339 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h534 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h535 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h534
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h535
  have _h533 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h534
    let h_nonempty := h535
    exact (inferInstance))
  have _h536 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact330 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact340 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact341 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h540 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h541 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h540
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h541
  have _h539 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h540
    let h_nonempty := h541
    exact (inferInstance))
  have _h542 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic43 _ _ _ _ _ fact340 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact342 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h546 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h546
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact343 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact344 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact342 fact343 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact345 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact346 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact347 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact346 fact334 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact348 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact349 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact350 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact351 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact335 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact352 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact353 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact354 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h563 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h564 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h563
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h564
  have _h562 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h563
    let h_nonempty := h564
    exact (inferInstance))
  have _h565 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact353 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact355 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact356 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h569 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h570 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h569
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h570
  have _h568 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h569
    let h_nonempty := h570
    exact (inferInstance))
  have _h571 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ fact355 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact357 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact358 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h577 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h578 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h577
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h578
  have _h576 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h577
    let h_nonempty := h578
    exact (inferInstance))
  have _h579 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact357 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact359 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact360 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact361 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact362 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact359 fact361 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact363 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact364 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h591 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h592 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h591
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h592
  have _h590 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h591
    let h_nonempty := h592
    exact (inferInstance))
  have _h593 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic45 _ _ _ fact363 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact365 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact349 fact335 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact366 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact367 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h599 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h600 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h599
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h600
  have _h598 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h599
    let h_nonempty := h600
    exact (inferInstance))
  have _h601 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact366 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact368 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact369 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h605 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h606 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h605
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h606
  have _h604 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h605
    let h_nonempty := h606
    exact (inferInstance))
  have _h607 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic46 _ _ _ _ _ fact368 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact370 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h612 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h612
  have h613 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h612
    let h_countable_bounded := h613
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact371 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact372 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h615 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic31 _ _ fact371 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact373 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact374 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic17 _ _ _ fact373 fact355 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact375 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact376 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h624 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h625 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h624
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h625
  have _h623 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h624
    let h_nonempty := h625
    exact (inferInstance))
  have _h626 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ fact375 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact377 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ _ fact373 fact348 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact378 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact379 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact380 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact381 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic11 _ _ _ fact373 fact380 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact382 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact383 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h642 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h643 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h642
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h643
  have _h641 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h642
    let h_nonempty := h643
    exact (inferInstance))
  have _h644 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic44 _ _ _ fact382 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact384 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact363 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact385 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h650 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h651 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h650
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h651
  have _h649 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h650
    let h_nonempty := h651
    exact (inferInstance))
  have _h652 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact384 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact386 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h656 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h657 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h656
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h657
  have _h655 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h656
    let h_nonempty := h657
    exact (inferInstance))
  have _h658 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic47 _ _ _ _ _ fact374 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact387 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have h662 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h663 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h662
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h663
  have _h661 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h662
    let h_nonempty := h663
    exact (inferInstance))
  have _h664 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic41 _ _ _ fact326 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact388 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact389 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact390 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h670 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h671 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h670
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h671
  have _h669 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h670
    let h_nonempty := h671
    exact (inferInstance))
  have _h672 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic41 _ _ _ fact389 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact391 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact392 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact393 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact394 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact395 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic23 _ _ _ fact392 fact394 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact396 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact395 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact397 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have h684 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h685 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h684
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h685
  have _h683 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h684
    let h_nonempty := h685
    exact (inferInstance))
  have _h686 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ fact333 fact393 fact396 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact398 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact399 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact398 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact400 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic11 _ _ _ fact399 fact392 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact401 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact402 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic11 _ _ _ fact345 fact401 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact403 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact404 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact401 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact405 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic11 _ _ _ fact342 fact404 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact406 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact407 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic11 _ _ _ fact350 fact406 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact408 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact409 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h710 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h711 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h710
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h711
  have _h709 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h710
    let h_nonempty := h711
    exact (inferInstance))
  have _h712 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic44 _ _ _ fact408 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact410 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h716 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h717 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h716
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h717
  have _h715 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h716
    let h_nonempty := h717
    exact (inferInstance))
  have _h718 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic44 _ _ _ fact355 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact411 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact412 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic16 _ _ _ fact373 fact411 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact413 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h724 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h725 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h724
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h725
  have _h723 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h724
    let h_nonempty := h725
    exact (inferInstance))
  have _h726 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic44 _ _ _ fact412 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact414 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h730 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h731 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h730
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h731
  have _h729 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h730
    let h_nonempty := h731
    exact (inferInstance))
  propLogic31 _ _ fact388 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact415 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact416 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h737 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h738 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h737
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h738
  have _h736 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h737
    let h_nonempty := h738
    exact (inferInstance))
  have _h739 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic48 _ _ _ fact415 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact417 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic11 _ _ _ fact349 fact393 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact418 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h745 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h746 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h745
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h746
  have _h744 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h745
    let h_nonempty := h746
    exact (inferInstance))
  have _h747 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic47 _ _ _ _ _ fact411 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact419 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h750 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic31 _ _ fact371 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact420 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h754 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h755 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h754
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h755
  have _h753 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h754
    let h_nonempty := h755
    exact (inferInstance))
  have _h756 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic44 _ _ _ fact375 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact421 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact422 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h760 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h761 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h760
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h761
  have _h759 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h760
    let h_nonempty := h761
    exact (inferInstance))
  have _h762 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic41 _ _ _ fact421 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact423 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact424 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic11 _ _ _ fact373 fact423 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact425 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h768 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h769 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h768
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h769
  have _h767 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h768
    let h_nonempty := h769
    exact (inferInstance))
  have _h770 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic44 _ _ _ fact382 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact426 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact427 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h776 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h777 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h776
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h777
  have _h775 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h776
    let h_nonempty := h777
    exact (inferInstance))
  have _h778 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic44 _ _ _ fact426 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact428 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h782 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h783 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h782
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h783
  have _h781 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h782
    let h_nonempty := h783
    exact (inferInstance))
  have _h784 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic47 _ _ _ _ _ fact374 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact429 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact430 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact429 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact431 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact430 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact432 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact433 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ _ fact431 fact432 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact434 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact435 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have h799 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h800 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h799
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h800
  have _h798 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h799
    let h_nonempty := h800
    exact (inferInstance))
  have _h801 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic44 _ _ _ fact434 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact436 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact437 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact436 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact438 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h807 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h808 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h807
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h808
  have _h806 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h807
    let h_nonempty := h808
    exact (inferInstance))
  have _h809 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact437 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact439 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact440 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact439 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact441 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h815 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h816 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h815
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h816
  have _h814 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h815
    let h_nonempty := h816
    exact (inferInstance))
  have _h817 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact440 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact442 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact443 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact444 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact445 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact446 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact445 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact447 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have h827 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h828 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h827
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h828
  have _h826 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h827
    let h_nonempty := h828
    exact (inferInstance))
  have _h829 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ fact333 fact444 fact446 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact448 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h833 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h834 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h833
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h834
  have _h832 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h833
    let h_nonempty := h834
    exact (inferInstance))
  have _h835 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact439 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact449 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact345 fact442 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact450 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact451 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact452 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact342 fact451 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact453 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact346 fact443 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact454 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact455 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact350 fact454 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact456 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h853 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h854 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h853
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h854
  have _h852 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h853
    let h_nonempty := h854
    exact (inferInstance))
  have _h855 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact408 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact457 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h859 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h860 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h859
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h860
  have _h858 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h859
    let h_nonempty := h860
    exact (inferInstance))
  have _h861 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact355 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact458 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h865 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h866 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h865
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h866
  have _h864 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h865
    let h_nonempty := h866
    exact (inferInstance))
  have _h867 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact412 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact459 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h871 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h872 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h871
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h872
  have _h870 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h871
    let h_nonempty := h872
    exact (inferInstance))
  propLogic31 _ _ fact436 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact460 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h876 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h877 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h876
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h877
  have _h875 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h876
    let h_nonempty := h877
    exact (inferInstance))
  have _h878 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ fact415 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact461 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact349 fact444 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact462 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h884 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h885 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h884
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h885
  have _h883 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h884
    let h_nonempty := h885
    exact (inferInstance))
  have _h886 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ fact411 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact463 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h889 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic31 _ _ fact371 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact464 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h893 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h894 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h893
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h894
  have _h892 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h893
    let h_nonempty := h894
    exact (inferInstance))
  have _h895 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact375 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact465 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact466 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h899 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h900 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h899
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h900
  have _h898 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h899
    let h_nonempty := h900
    exact (inferInstance))
  have _h901 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact465 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact467 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact468 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact373 fact467 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact469 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h907 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h908 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h907
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h908
  have _h906 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h907
    let h_nonempty := h908
    exact (inferInstance))
  have _h909 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact382 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact470 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h913 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h914 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h913
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h914
  have _h912 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h913
    let h_nonempty := h914
    exact (inferInstance))
  have _h915 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact426 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact471 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h919 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h920 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h919
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h920
  have _h918 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h919
    let h_nonempty := h920
    exact (inferInstance))
  have _h921 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ fact374 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact472 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have h925 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h926 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h925
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h926
  have _h924 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h925
    let h_nonempty := h926
    exact (inferInstance))
  have _h927 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact434 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact473 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h933 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h933
  (by
    let X := ℕ
    let h_infinite := h933
    exact (inferInstance))
theorem fact474 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h935 : Countable ℕ := inferInstance
  let : Countable ℕ := h935
  have h936 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h936
  (by
    let X := ℕ
    let h_countable := h935
    let h_infinite := h936
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact475 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic49 _ _ _ fact473 fact474 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact476 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact477 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h940 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h940
  have _h939 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h940
    exact (inferInstance))
  have _h941 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ fact476 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact478 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact479 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact478 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact481 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact482 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ _ fact479 fact481 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact483 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact482 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact484 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h954 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h954
  have _h953 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h954
    exact (inferInstance))
  have _h955 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ fact483 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact485 : Countable (CofiniteTopology ℕ) :=
  have h961 : Countable ℕ := inferInstance
  let : Countable ℕ := h961
  (by
    let X := ℕ
    let h_countable := h961
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact486 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h963 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h963
  (by
    let X := ℕ
    let h_infinite := h963
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact487 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ _ fact485 fact478 fact486 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact488 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have h966 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h966
  have _h965 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h966
    exact (inferInstance))
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact489 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h969 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h969
  have _h968 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h969
    exact (inferInstance))
  have _h970 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic51 _ _ _ _ _ _ _ fact488 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact490 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h974 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h974
  have _h973 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h974
    exact (inferInstance))
  have _h975 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ fact482 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact491 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact492 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact493 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact494 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact495 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact496 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact497 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact495 fact496 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact498 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact491 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact499 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact500 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact498 fact499 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact501 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact502 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact503 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact504 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact503 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact505 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact506 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact502 fact505 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact507 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact508 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact485 fact507 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact509 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact510 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1006 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1006
  have _h1005 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1006
    exact (inferInstance))
  have _h1007 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ fact509 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact511 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1012 : Countable ℕ := inferInstance
  let : Countable ℕ := h1012
  (by
    let X := ℕ
    let h_countable := h1012
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact512 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact511 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact513 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact503 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact514 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact512 fact513 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact515 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact501 fact504 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact516 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact478 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact517 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact516 fact476 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact518 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1025 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1025
  have _h1024 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1025
    exact (inferInstance))
  have _h1026 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ _ _ fact517 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact519 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic23 _ _ _ fact507 fact513 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact520 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact511 fact519 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact521 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1034 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1034
  have _h1033 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1034
    exact (inferInstance))
  have _h1035 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ fact481 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact522 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact523 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ _ fact522 fact503 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact524 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact516 fact523 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact525 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact478 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact526 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic11 _ _ _ fact525 fact522 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact527 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have h1047 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1047
  have _h1046 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1047
    exact (inferInstance))
  have _h1048 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ _ _ fact480 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact528 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1052 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1052
  have _h1051 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1052
    exact (inferInstance))
  have _h1053 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact476 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact529 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1057 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1057
  have _h1056 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1057
    exact (inferInstance))
  have _h1058 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact483 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact530 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1062 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1062
  have _h1061 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1062
    exact (inferInstance))
  have _h1063 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ _ _ fact488 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact531 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1067 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1067
  have _h1066 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1067
    exact (inferInstance))
  have _h1068 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact482 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact532 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact491 fact442 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact533 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact534 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact495 fact451 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact535 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact498 fact443 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact536 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact502 fact454 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact537 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact538 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1082 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1082
  have _h1081 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1082
    exact (inferInstance))
  have _h1083 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact537 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact539 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic11 _ _ _ fact467 fact446 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact540 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact479 fact539 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact541 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact542 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact543 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact542 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact544 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1095 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1095
  have _h1094 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1095
    exact (inferInstance))
  have _h1096 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact543 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact545 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1100 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1100
  have _h1099 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1100
    exact (inferInstance))
  propLogic31 _ _ fact436 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact546 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact480 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact547 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1106 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1106
  have _h1105 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1106
    exact (inferInstance))
  have _h1107 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ fact546 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact548 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact501 fact444 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact549 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1113 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1113
  have _h1112 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1113
    exact (inferInstance))
  have _h1114 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ fact517 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact550 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact551 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1120 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1120
  have _h1119 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1120
    exact (inferInstance))
  propLogic31 _ _ fact550 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact552 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1124 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1124
  have _h1123 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1124
    exact (inferInstance))
  have _h1125 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact481 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact553 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1129 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1129
  have _h1128 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1129
    exact (inferInstance))
  have _h1130 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact465 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact554 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact525 fact467 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact555 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact556 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1138 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1138
  have _h1137 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1138
    exact (inferInstance))
  have _h1139 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact555 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact557 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1143 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1143
  (by
    let X := ℕ
    let h_infinite := h1143
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact558 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1145 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1145
  have _h1144 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1145
    exact (inferInstance))
  have _h1146 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact557 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact559 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1150 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1150
  have _h1149 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1150
    exact (inferInstance))
  have _h1151 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ fact480 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact560 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact561 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have h1156 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1156
  have _h1155 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1156
    exact (inferInstance))
  propLogic52 _ _ _ _ _ _ fact495 fact511 fact478 fact486 fact560 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact562 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have h1159 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1159
  have _h1158 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1159
    exact (inferInstance))
  have _h1160 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact561 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact563 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1163 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1164 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ fact340 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact564 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact565 : CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact564 fact343 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact566 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact567 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact568 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact569 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact568 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact570 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact569 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact571 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact572 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact573 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic24 _ _ _ fact570 fact572 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact574 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ _ fact567 fact573 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact575 : ¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1181 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1182 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ fact574 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact576 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact564 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact577 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact566 fact576 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact578 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact577 fact576 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact579 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact580 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact579 fact351 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact581 : ¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1195 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1196 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact353 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact582 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact583 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact584 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact585 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact583 fact584 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact586 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact587 : FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact586 fact361 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact588 : LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact578 fact335 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact589 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1211 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h1212 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact366 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact590 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact591 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact592 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic31 _ _ fact591 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact593 : T0Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact582 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact594 : T0Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic26 _ _ _ fact593 fact380 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact595 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1224 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1225 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact437 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact596 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1228 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1229 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact440 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact597 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact598 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1232 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1233 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic51 _ _ _ _ _ _ _ fact597 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact599 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1236 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1237 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact439 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact600 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact492 fact442 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact601 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact600 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact602 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact496 fact451 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact603 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact499 fact443 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact604 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact505 fact454 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact605 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1250 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1251 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact537 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact606 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1254 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1255 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact509 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact607 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact608 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1258 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1259 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact607 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact609 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1262 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic31 _ _ fact436 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact610 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic10 _ _ _ fact492 fact607 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact611 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1267 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1268 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ fact610 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact612 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact504 fact444 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact613 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact614 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1273 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1274 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic46 _ _ _ _ _ fact613 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact615 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1277 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic31 _ _ fact550 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact616 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic17 _ _ _ fact522 fact509 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact617 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact616 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact618 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1284 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1285 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact617 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact619 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1288 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1289 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact465 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact620 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact522 fact467 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact621 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact622 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1294 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1295 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact621 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact623 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact621 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact624 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1300 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1301 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact623 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact625 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1304 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1305 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ fact616 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact626 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact623 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact627 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic6 _ _ _ fact522 fact626 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact628 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1312 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  have _h1313 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact627 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact629 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h1316 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1317 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ fact298 fact444 fact446 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact630 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1320 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1321 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic56 _ _ _ _ _ fact300 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact631 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact302 fact443 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact632 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact305 fact454 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact633 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact307 fact539 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact634 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1330 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic31 _ _ fact436 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact635 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1333 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1334 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ fact311 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact636 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact304 fact444 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact637 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact318 fact445 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact638 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1341 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1342 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ fact465 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact639 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic11 _ _ _ fact319 fact467 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact640 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1347 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1348 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact321 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact641 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1351 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1352 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact322 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact642 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
theorem fact643 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h1357 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1358 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ fact324 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact644 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1361 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1362 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ fact124 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact645 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact646 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact645 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact647 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1367 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1368 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ fact646 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact648 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact649 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1371 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1372 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic57 _ _ _ _ _ _ _ fact648 fact127 fact130 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact650 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact651 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact652 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact646 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact653 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact654 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1381 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1382 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ fact653 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact655 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact656 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1385 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1386 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic58 _ _ _ _ _ fact655 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact657 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact658 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact657 fact134 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact659 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1391 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1392 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ fact645 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact660 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact661 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact660 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact662 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact661 fact136 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact663 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact664 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact663 fact128 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact665 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact666 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic3 _ _ fact665 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact667 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact666 fact140 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact668 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1407 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1408 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic59 _ _ _ fact141 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact669 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact660 fact127 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact670 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact651 fact652 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact671 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1415 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1416 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic60 _ _ _ _ _ fact670 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact672 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact665 fact139 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact673 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact674 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact673 fact129 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact675 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1423 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1424 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ fact123 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact676 : T0Space TopologyByExample.Telophase :=
  propLogic3 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact677 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic26 _ _ _ fact676 fact122 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact678 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1431 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1432 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ fact143 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact679 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1435 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1436 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ fact144 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact680 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact674 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
theorem fact681 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1441 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1442 : Nonempty ℚ := inferInstance
  propLogic61 _ _ _ _ _ _ _ fact249 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact682 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact683 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1445 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1446 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ _ _ fact682 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact684 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact685 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact686 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic26 _ _ _ fact684 fact685 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact687 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic11 _ _ _ fact686 fact243 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact688 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact689 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact688 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact690 : TopologyByExample.DSpace ℚ :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact691 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic11 _ _ _ fact689 fact690 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact692 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact682 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact693 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1461 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1462 : Nonempty ℚ := inferInstance
  propLogic48 _ _ _ fact692 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact694 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact695 : TopologyByExample.SoberSpace ℚ :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact696 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic11 _ _ _ fact694 fact695 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact697 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact688 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact698 : TopologyByExample.TDSpace ℚ :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact699 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic11 _ _ _ fact697 fact698 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact700 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact688 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact701 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic11 _ _ _ fact700 fact269 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact702 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic11 _ _ _ fact688 fact255 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact703 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact704 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1481 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1482 : Nonempty ℚ := inferInstance
  propLogic44 _ _ _ fact703 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact705 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic4 _ _ fact696 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
theorem fact706 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact703 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact707 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ _ fact700 fact706 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact708 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1491 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  have _h1492 : Nonempty ℚ := inferInstance
  propLogic44 _ _ _ fact707 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact709 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact710 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact711 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact712 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic62 _ _ _ _ fact709 fact710 fact711 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact713 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact714 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact713 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact715 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact716 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact717 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact718 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact719 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact716 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact720 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact719 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact721 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact722 : ¬(Finite TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact718 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact723 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact710 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact724 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic17 _ _ _ fact709 fact721 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact725 : ¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact726 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact718 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact727 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact728 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact729 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact730 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact721 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact731 : ¬(T2Space TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact730 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealScottSpace)))
theorem fact732 : ¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace) :=
  propLogic21 _ _ _ fact719 fact713 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact733 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact734 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact735 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact734 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact736 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact737 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic63 _ _ _ fact735 fact736 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact738 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1530 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1530
  have h1531 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1530
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1531
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1530
    let h_infinite := h1531
    exact (Infinite.not_finite))
theorem fact739 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact733 fact738 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact740 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic54 _ _ _ fact739 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact741 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact742 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact743 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact744 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ _ fact742 fact743 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact745 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact744 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact746 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact747 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact748 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact747 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact749 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic63 _ _ _ fact745 fact748 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact750 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1552 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1552
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1552
    exact (not_countable))
theorem fact751 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic54 _ _ _ fact750 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact752 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact753 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic55 _ _ _ fact752 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact754 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic54 _ _ _ fact738 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact755 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact756 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact757 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic10 _ _ _ fact755 fact756 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact758 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic55 _ _ _ fact757 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact759 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic63 _ _ _ fact744 fact747 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact739 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact761 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic54 _ _ _ fact760 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact762 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact763 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact764 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ _ fact762 fact763 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact765 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact764 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact766 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact765 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact767 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact741 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact768 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact767 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact769 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact768 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact770 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact766 fact769 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact771 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact772 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic63 _ _ _ fact770 fact771 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact773 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact774 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact773 fact750 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact775 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic54 _ _ _ fact774 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact776 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact777 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic17 _ _ _ fact776 fact752 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact778 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact777 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact779 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic55 _ _ _ fact778 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact780 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact773 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact781 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic63 _ _ _ fact780 fact776 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact782 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact783 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic55 _ _ _ fact782 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact784 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact785 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic55 _ _ _ fact784 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact786 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic55 _ _ _ fact777 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact787 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact784 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact788 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic6 _ _ _ fact776 fact787 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact789 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic55 _ _ _ fact788 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact790 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact791 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact792 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic9 _ _ _ fact790 fact791 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact793 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact792 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact794 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact795 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact794 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact796 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact795 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact797 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact798 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact797 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact799 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact800 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact798 fact799 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact801 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact794 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact802 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact803 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact802 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact804 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact803 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact805 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact804 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact806 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact807 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact806 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact808 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact807 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact809 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact810 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact811 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact808 fact810 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact812 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact806 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact813 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact812 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact814 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact810 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact815 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact814 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact816 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact813 fact815 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact817 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact804 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact818 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact819 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact806 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact820 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact821 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact820 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact822 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact819 fact821 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact823 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact824 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact802 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact825 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact824 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact826 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic24 _ _ _ fact823 fact825 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact827 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ _ fact808 fact826 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact828 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact827 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact829 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact812 fact814 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact830 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact804 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact831 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact830 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact832 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact807 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact833 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact834 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic23 _ _ _ fact832 fact833 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact835 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact836 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact834 fact835 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact837 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact838 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic23 _ _ _ fact837 fact819 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact839 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact838 fact820 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact840 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact791 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact841 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact797 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact842 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact841 fact790 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact843 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact844 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact843 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact845 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic24 _ _ _ fact823 fact844 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact846 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic49 _ _ _ fact797 fact845 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact847 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact846 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact848 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact849 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic23 _ _ _ fact823 fact837 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact850 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact849 fact824 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact851 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ _ fact848 fact850 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact852 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact853 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact826 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact854 : BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact131 fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact855 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact755 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact856 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact133 fact855 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact857 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact858 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact137 fact857 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact859 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact752 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact860 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact861 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact140 fact860 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact862 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic44 _ _ _ fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact863 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic23 _ _ _ fact857 fact860 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact864 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact139 fact863 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact865 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact778 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact866 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic44 _ _ _ fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact867 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact122 fact776 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact868 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic44 _ _ _ fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact869 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic44 _ _ _ fact144 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact870 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact777 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact871 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic44 _ _ _ fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact872 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact124 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact873 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact503 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact874 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact125 fact873 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact875 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic41 _ _ _ fact597 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact876 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact873 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact877 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact126 fact876 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact878 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact879 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact133 fact878 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact880 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact134 fact496 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact881 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact135 fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact882 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact136 fact505 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact883 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact137 fact507 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact884 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic41 _ _ _ fact509 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact885 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact140 fact513 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact886 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact887 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact127 fact504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact888 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact889 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact142 fact888 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact890 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact139 fact519 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact891 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic41 _ _ _ fact617 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact892 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact893 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic64 _ _ _ fact122 fact522 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact894 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact895 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact144 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact896 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic41 _ _ _ fact616 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact897 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact898 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1802 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ fact798 fact153 fact168 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact899 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact736 fact898 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact900 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1808 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1809 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ _ _ fact150 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact901 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic66 _ _ _ fact900 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact902 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1814 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1815 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact804 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact903 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic66 _ _ _ fact902 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact904 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact755 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact905 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact808 fact152 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact906 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact904 fact905 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact907 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact813 fact154 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact908 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact748 fact907 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact909 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact837 fact155 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact910 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact857 fact909 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact911 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact752 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact912 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact756 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact913 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact819 fact158 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact914 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact860 fact913 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact915 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact757 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact916 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact812 fact153 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact917 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact747 fact916 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact918 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1848 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h1849 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact830 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact919 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic66 _ _ _ fact918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact920 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact832 fact149 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact921 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact833 fact156 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact922 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact920 fact921 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact923 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact771 fact922 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact924 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact838 fact161 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact925 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact863 fact924 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact926 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact778 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact927 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic11 _ _ _ fact841 fact163 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact928 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic65 _ _ _ fact776 fact927 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact929 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact782 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact930 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact784 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact931 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact777 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact932 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic67 _ _ _ fact788 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact933 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1880 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1881 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic55 _ _ _ fact389 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact934 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact933 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact935 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact936 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic26 _ _ _ fact296 fact391 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact937 : TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact935 fact936 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact938 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have _h1892 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1893 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic57 _ _ _ _ _ _ _ fact298 fact393 fact396 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact939 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact736 fact938 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact940 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact935 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact941 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic26 _ _ _ fact299 fact392 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact942 : TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact940 fact941 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact943 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1904 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1905 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic58 _ _ _ _ _ fact300 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact944 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact943 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact945 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact946 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic26 _ _ _ fact302 fact945 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact947 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact904 fact946 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact948 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic26 _ _ _ fact305 fact406 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact949 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact748 fact948 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact950 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic54 _ _ _ fact752 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact951 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1922 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic31 _ _ fact388 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact952 : ¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact951 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact953 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic54 _ _ _ fact757 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact954 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic26 _ _ _ fact304 fact393 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact955 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact747 fact954 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact956 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic26 _ _ _ fact307 fact394 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact957 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic23 _ _ _ fact941 fact956 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact958 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact771 fact957 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact959 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic54 _ _ _ fact778 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact960 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h1941 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h1942 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  propLogic55 _ _ _ fact421 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact961 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic55 _ _ _ fact960 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact962 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic26 _ _ _ fact319 fact423 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact963 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic63 _ _ _ fact776 fact962 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact964 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic54 _ _ _ fact782 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact965 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic54 _ _ _ fact784 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact966 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic54 _ _ _ fact777 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact967 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic54 _ _ _ fact788 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact968 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact712 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact969 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact970 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact715 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact971 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact794 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact972 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact973 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact717 fact972 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact974 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact718 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact975 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact713 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact976 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact720 fact815 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact977 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact721 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact978 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact723 fact821 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact979 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact719 fact814 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact980 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact727 fact835 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact981 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact728 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact982 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact729 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact983 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact709 fact790 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact984 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact724 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact985 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
theorem fact986 : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact985 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact987 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
theorem fact988 : T2Space TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact987 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
theorem fact989 : T1Space TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
theorem fact990 : TopologyByExample.TDSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ThomasPlank)))
theorem fact991 : ¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank) :=
  propLogic10 _ _ _ fact990 fact986 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact992 : ¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact991 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact993 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.scatteredSpace
theorem fact994 : BaireSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact993 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ThomasPlank)))
theorem fact995 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
theorem fact996 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
theorem fact997 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact996 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact998 : TotallyDisconnectedSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact987 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ThomasPlank)))
theorem fact999 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
theorem fact1000 : ZeroDimensionalSpace TopologyByExample.ThomasPlank :=
  propLogic25 _ _ _ _ fact988 fact998 fact999 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
theorem fact1001 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic11 _ _ _ fact988 fact999 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ThomasPlank)))
theorem fact1002 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic11 _ _ _ fact1001 fact999 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1003 : PrespectralSpace TopologyByExample.ThomasPlank :=
  propLogic26 _ _ _ fact1000 fact1002 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
theorem fact1004 : TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1002 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1005 : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ThomasPlank.not_countableChainCondition
theorem fact1006 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact1005 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ThomasPlank)))
theorem fact1007 : ¬(Countable TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ fact1006 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1008 : TopologyByExample.DSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact1009 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank) :=
  propLogic10 _ _ _ fact990 fact986 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact1010 : ¬(SecondCountableTopology TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact985 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1011 : TopologyByExample.SoberSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ThomasPlank)))
theorem fact1012 : T0Space TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact993 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThomasPlank)))
theorem fact1013 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact1014 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1013 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1015 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic16 _ _ _ fact688 fact1014 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1016 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact697 fact1015 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1017 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1016 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1018 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact685 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1019 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact1020 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1021 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1020 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1022 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact1021 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1023 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact684 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact682 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1025 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact697 fact1015 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1026 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact694 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
