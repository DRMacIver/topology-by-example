/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact1 : Finite Bool :=
  have h3 : Finite Bool := inferInstance
  let : Finite Bool := h3
  (by
    let X := Bool
    let h_finite := h3
    exact (inferInstance))
theorem fact2 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact3 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact5 : BaireSpace Bool :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact6 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact7 : CompactSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact8 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h16 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h15 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic4 (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact3 h16
    exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact9 : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h17 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h14 : CompletelyNormalSpace Bool := propLogic2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact8 h17
    exact h14
theorem fact10 : ¬(Subsingleton Bool) :=
  have h20 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h20
  (by
    let X := Bool
    let h_nontrivial := h20
    exact (not_subsingleton X))
theorem fact11 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact3 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact12 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact13 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact14 : Countable Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact15 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact16 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact17 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact18 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact19 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact20 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic23 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact21 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact22 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact23 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic62 _ _ _ fact22 fact0 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact24 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic23 _ _ _ fact3 fact10 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact25 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact26 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact27 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact28 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact29 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic79 _ _ fact23 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact30 : TotallyDisconnectedSpace Bool :=
  propLogic26 _ _ _ _ fact7 fact16 fact15 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact31 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact32 : RegularSpace Bool :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact33 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic97 _ _ _ fact24 fact0 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact34 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact35 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact36 : SigmaCompactSpace Bool :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact37 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact38 : T2Space Bool :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact39 : T1Space Bool :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact40 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact41 : TotallySeparatedSpace Bool :=
  propLogic28 _ _ _ fact37 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact42 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic20 _ _ _ _ fact34 fact9 fact17 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact43 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact44 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact45 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact46 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact47 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic10 _ _ _ fact44 fact46 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact48 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact47 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact49 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact50 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact51 : CompactSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact45 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact52 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact44 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact53 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact54 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact55 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact56 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact57 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact56 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact58 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact59 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact61 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic45 _ _ fact60 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact62 : SecondCountableTopology unitInterval :=
  propLogic9 _ _ _ fact44 fact61 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (unitInterval)))
theorem fact63 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic3 _ _ fact62 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact64 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact65 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic46 _ _ _ _ fact63 fact54 fact64 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact66 : RegularSpace unitInterval :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact67 : RegularSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact66 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact68 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic48 _ _ _ _ fact63 fact67 fact65 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact69 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact71 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact72 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic11 _ _ fact71 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact73 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact74 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact75 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact76 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic21 _ _ _ fact75 fact72 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact77 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact78 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ fact45 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact79 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic10 _ _ _ fact67 fact78 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact80 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact81 : LocallyPathConnectedSpace unitInterval :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact82 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact83 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic52 _ _ _ fact82 fact56 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact84 : T2Space unitInterval :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact85 : T2Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact84 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact86 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic24 _ _ fact45 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact87 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic53 _ _ _ _ _ fact85 fact49 fact86 fact58 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact88 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact89 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact90 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact89 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact91 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact60 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic13 _ _ _ fact81 fact91 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact93 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact92 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact94 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact95 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact96 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic11 _ _ fact71 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact97 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic3 _ _ fact61 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact98 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact99 : T1Space unitInterval :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact100 : T1Space (ℕ → unitInterval) :=
  propLogic3 _ _ fact99 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact101 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact102 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact103 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact102 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact104 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact102 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact105 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact104 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact106 : T0Space unitInterval :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact107 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic41 _ _ _ fact106 fact104 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact108 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic1 _ _ fact107 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact109 : CompactSpace (OnePoint (ℕ)) :=
  propLogic65 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact110 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact111 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact112 : T2Space ℕ :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact113 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact114 : T2Space (OnePoint (ℕ)) :=
  propLogic66 _ _ _ fact112 fact113 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact115 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
theorem fact116 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic67 _ _ _ _ fact112 fact113 fact115 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
theorem fact117 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact118 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic68 _ _ fact117 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact119 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic69 _ _ _ _ _ fact109 fact114 fact116 fact118 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
theorem fact120 : Countable ℕ :=
  have h209 : Countable ℕ := inferInstance
  let : Countable ℕ := h209
  (by
    let X := ℕ
    let h_countable := h209
    exact (inferInstance))
theorem fact121 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact122 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact123 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic68 _ _ fact122 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
theorem fact124 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ _ fact119 fact123 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
theorem fact125 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact126 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic10 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact127 : Countable (OnePoint (ℕ)) :=
  propLogic68 _ _ fact120 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact128 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact129 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact130 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic71 _ _ fact129 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact131 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact132 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ _ _ fact112 fact113 fact131 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact133 : ¬(Finite ℕ) :=
  have h230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h230
  (by
    let X := ℕ
    let h_infinite := h230
    exact (Infinite.not_finite))
theorem fact134 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact110 fact133 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact135 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic73 _ _ fact134 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact136 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact137 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic72 _ _ _ _ fact112 fact113 fact136 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact138 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h239 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h238 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic80 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact120 fact110 h239
    exact h238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact139 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h240 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h237 : FirstCountableTopology (OnePoint (ℕ)) := propLogic15 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact138 fact123 h240
    exact h237
theorem fact140 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact141 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic75 _ _ _ _ _ _ _ _ fact140 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact142 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic98 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact143 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic99 _ _ _ fact118 fact142 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
theorem fact144 : RegularSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ _ _ fact112 fact113 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact145 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic10 _ _ _ fact144 fact125 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact146 : T1Space ℕ :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact147 : T1Space (OnePoint (ℕ)) :=
  propLogic68 _ _ fact146 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact148 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic19 _ _ _ fact118 fact147 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact149 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic78 _ _ _ fact148 fact135 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact150 : NormalSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ _ _ fact112 fact113 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact151 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact152 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic100 _ _ _ _ fact118 fact147 fact135 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact153 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic19 _ _ _ fact127 fact139 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact154 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic68 _ _ fact121 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact155 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact156 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact157 : T0Space ℕ :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact158 : T0Space (OnePoint (ℕ)) :=
  propLogic68 _ _ fact157 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact159 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic19 _ _ _ fact127 fact147 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact160 : SecondCountableTopology ℕ :=
  propLogic9 _ _ _ fact111 fact121 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact161 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h287 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h286 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic4 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact110 h287
    exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact162 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h288 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h285 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact161 h288
    exact h285
theorem fact163 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic20 _ _ _ _ fact160 fact162 fact129 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact164 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic81 _ _ _ _ fact112 fact113 fact163 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact165 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
theorem fact166 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact167 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact168 : CompactSpace Unit :=
  propLogic43 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact169 : Subsingleton Unit := inferInstance
theorem fact170 : DiscreteTopology Unit :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact171 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact172 : IndiscreteTopology Unit :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact173 : PerfectlyNormalSpace Unit :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact174 : CompletelyNormalSpace Unit :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact175 : PreconnectedSpace Unit :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
theorem fact176 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact177 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact178 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact179 : Finite Unit :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact180 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic4 _ _ fact178 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact181 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
theorem fact182 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h318 : Nonempty Unit := inferInstance
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact183 : LocallyCompactSpace Unit :=
  propLogic19 _ _ _ fact175 fact167 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
theorem fact184 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact185 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic79 _ _ fact182 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact186 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact187 : TopologyByExample.PunctiformSpace Unit :=
  propLogic101 _ _ _ fact167 fact186 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact188 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact189 : TopologicalSpace.SeparableSpace Unit :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact190 : SigmaCompactSpace Unit :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact191 : T0Space Unit :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact192 : T2Space Unit :=
  propLogic42 _ _ _ fact191 fact165 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Unit)))
theorem fact193 : T1Space Unit :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact194 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact195 : TotallyDisconnectedSpace Unit :=
  propLogic9 _ _ _ fact167 fact194 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact196 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic20 _ _ _ _ fact188 fact174 fact177 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact197 : CompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact198 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact199 : CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact4 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact201 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact202 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact203 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic10 _ _ _ fact201 fact202 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ fact200 fact203 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact205 : T2Space (ℕ → Bool) :=
  propLogic3 _ _ fact38 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact206 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact28 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact207 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact206 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact208 : T2Space TopologyByExample.CombSpace :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact209 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact210 : SecondCountableTopology (ℕ → Bool) :=
  propLogic3 _ _ fact34 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact211 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic102 _ _ _ _ _ _ _ _ fact197 fact205 fact207 fact198 fact208 fact209 fact210 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact212 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact213 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact30 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact214 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic3 _ _ fact35 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact215 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact216 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact217 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact218 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact219 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic9 _ _ _ fact217 fact218 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact220 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact221 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h387 : Nonempty (ℕ → Bool) := inferInstance
  have _h388 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic103 _ _ _ _ _ _ _ _ _ _ _ _ fact213 fact214 fact216 fact219 fact220 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact222 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact223 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact224 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact225 : RegularSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact226 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact227 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact228 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic29 _ _ _ _ _ fact224 fact225 fact226 fact227 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact229 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact228 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact230 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic30 _ _ _ _ fact229 fact219 fact225 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact231 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ fact223 fact230 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact232 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact43 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact233 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic104 _ _ _ _ _ _ _ _ fact197 fact232 fact198 fact228 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact234 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic11 _ _ fact10 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact235 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h413 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic49 _ _ fact234 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact236 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact237 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h416 : Nonempty (ℕ → Bool) := inferInstance
  have _h417 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic50 _ _ _ fact236 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact238 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic105 _ _ _ _ _ _ _ _ fact197 fact232 fact198 fact229 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact239 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact240 : T1Space (ℕ → Bool) :=
  propLogic3 _ _ fact39 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact241 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic21 _ _ _ fact241 fact234 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact243 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact244 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact245 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic37 _ _ _ fact216 fact244 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact246 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h434 : Nonempty (ℕ → Bool) := inferInstance
  have _h435 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic106 _ _ _ _ _ _ _ _ _ _ _ _ _ fact239 fact240 fact242 fact245 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact247 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic51 _ _ _ fact242 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact248 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h441 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h440 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic56 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact216 fact243 h441
  exact h440
theorem fact249 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder) :=
  have _h442 : Nonempty (ℕ → Bool) := inferInstance
  have _h443 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic107 _ _ _ _ _ fact198 fact248 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact250 : RegularSpace (ℕ → Bool) :=
  propLogic3 _ _ fact32 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact251 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact252 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic10 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact253 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic10 _ _ _ fact225 fact202 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact254 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact255 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic18 _ _ _ fact11 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact256 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h458 : Nonempty (ℕ → Bool) := inferInstance
  have _h459 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact255 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact257 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic57 _ _ _ _ fact198 fact208 fact245 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact258 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h464 : Nonempty (ℕ → Bool) := inferInstance
  have _h465 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic50 _ _ _ fact257 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact259 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic11 _ _ fact10 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact260 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h470 : Nonempty (ℕ → Bool) := inferInstance
  have _h471 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact259 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact261 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ fact210 fact219 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact262 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact263 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ fact214 fact262 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact264 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic24 _ _ fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact265 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ fact264 fact224 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact266 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h484 : Nonempty (ℕ → Bool) := inferInstance
  have _h485 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic44 _ _ _ fact245 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact267 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact268 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact269 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact270 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic41 _ _ _ fact268 fact269 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact271 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h494 : Nonempty (ℕ → Bool) := inferInstance
  have _h495 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic44 _ _ _ fact270 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact272 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact245 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact273 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h500 : Nonempty (ℕ → Bool) := inferInstance
  have _h501 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic44 _ _ _ fact272 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact274 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic20 _ _ _ _ fact261 fact212 fact231 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact275 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact276 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact275 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact277 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic37 _ _ _ fact216 fact276 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact278 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h512 : Nonempty (ℕ → Bool) := inferInstance
  have _h513 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic44 _ _ _ fact277 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact279 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h516 : Nonempty (ℕ → Bool) := inferInstance
  have h518 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h518
  have _h517 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h518
    exact (inferInstance))
  propLogic44 _ _ _ fact134 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact280 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact200 fact280 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact282 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact283 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h526 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h525 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact282 h526
    exact h525
theorem fact284 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h528 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h528
  have _h527 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h528
    exact (inferInstance))
  propLogic108 _ _ _ fact110 fact283 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact285 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h532 : Nonempty (ℕ → Bool) := inferInstance
  propLogic22 _ _ _ _ _ _ fact197 fact232 fact210 fact240 fact242 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact286 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic109 _ _ _ _ _ fact285 fact110 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact287 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact223 fact129 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact288 : LindelofSpace ℕ :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact289 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic84 _ _ _ _ _ fact197 fact288 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact290 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact291 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact232 fact290 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact292 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic10 _ _ _ fact289 fact291 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
theorem fact293 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have h549 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h549
  have _h548 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h549
    exact (inferInstance))
  propLogic49 _ _ fact234 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact294 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact295 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic51 _ _ _ fact242 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact296 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact297 : LocallyCompactSpace ℕ :=
  propLogic15 _ _ _ fact296 fact128 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact298 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact252 fact297 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact299 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h562 : Nonempty (ℕ → Bool) := inferInstance
  have h564 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h564
  have _h563 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h564
    exact (inferInstance))
  propLogic51 _ _ _ fact255 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact300 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact301 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic25 _ _ _ _ _ fact205 fact239 fact264 fact300 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact302 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact303 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic62 _ _ _ fact117 fact302 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact304 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic79 _ _ fact303 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact305 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic54 _ _ _ fact301 fact304 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact306 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic27 _ _ _ _ _ fact232 fact200 fact210 fact234 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact307 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h577 : Nonempty (ℕ → Bool) := inferInstance
  have h579 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h579
  have _h578 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h579
    exact (inferInstance))
  propLogic47 _ _ _ fact306 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact308 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h582 : Nonempty (ℕ → Bool) := inferInstance
  have h584 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h584
  have _h583 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h584
    exact (inferInstance))
  propLogic51 _ _ _ fact259 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact309 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact210 fact160 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact310 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact214 fact121 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact311 : SigmaCompactSpace ℕ :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact312 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact264 fact311 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact313 : TotallySeparatedSpace ℕ :=
  propLogic15 _ _ _ fact290 fact157 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact314 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact315 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact213 fact314 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact316 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic3 _ _ fact40 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact317 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic19 _ _ _ fact120 fact146 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact318 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic43 _ _ _ fact316 fact317 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact319 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic20 _ _ _ _ fact309 fact284 fact287 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
theorem fact320 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact321 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact322 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact323 : BaireSpace ℝ :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact324 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact325 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact326 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact327 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h613 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h612 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact326 h613
    exact h612
theorem fact328 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact329 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact330 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact331 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact332 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact333 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact334 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact335 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact336 : ¬(Subsingleton ℝ) :=
  have _h624 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact337 : ¬(DiscreteTopology ℝ) :=
  propLogic56 _ _ _ fact331 fact336 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact338 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact339 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact340 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact341 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic21 _ _ _ fact340 fact337 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact342 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact343 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact344 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact343 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact345 : LindelofSpace ℝ :=
  propLogic2 _ _ fact344 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact346 : LocallyCompactSpace ℝ :=
  propLogic19 _ _ _ fact331 fact332 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact347 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact348 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact349 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact322 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact350 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact351 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact352 : RegularSpace ℝ :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact353 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic92 _ _ _ fact332 fact351 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact354 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic23 _ _ _ fact321 fact336 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact355 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic42 _ _ _ fact349 fact345 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact356 : SecondCountableTopology ℝ :=
  propLogic9 _ _ _ fact349 fact355 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact357 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h659 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h658 : T2Space ℝ := propLogic4 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact326 h659
    exact h658
theorem fact358 : T1Space ℝ :=
  propLogic2 _ _ fact357 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact359 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact351 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact360 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic41 _ _ _ fact330 fact336 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact361 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact359 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact362 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic20 _ _ _ _ fact356 fact327 fact333 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact363 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic37 _ _ _ fact331 fact342 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact364 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact365 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact366 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact365 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact367 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact368 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact369 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact370 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact371 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact372 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact373 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact374 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h681 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h680 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic21 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact372 fact373 h681
  exact h680
theorem fact375 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic35 _ _ _ _ fact364 fact371 fact374 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact376 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact372 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact377 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact371 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact378 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact379 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact380 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact381 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact382 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic86 _ _ _ _ _ fact376 fact377 fact380 fact381 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact383 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact384 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact385 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact386 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic29 _ _ _ _ _ fact383 fact384 fact377 fact385 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact387 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact388 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic30 _ _ _ _ fact387 fact372 fact384 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact389 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact390 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic10 _ _ _ fact384 fact389 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact391 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact392 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic19 _ _ _ fact365 fact391 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact393 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic59 _ _ _ _ fact372 fact377 fact373 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact394 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic110 _ _ _ _ _ fact383 fact384 fact377 fact393 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact395 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic21 _ _ _ fact372 fact375 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact396 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic37 _ _ _ fact370 fact381 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact397 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ _ fact392 fact381 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact398 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact396 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact399 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic20 _ _ _ _ fact372 fact368 fact388 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact400 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact197 fact7 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact401 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact200 fact4 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact402 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic43 _ _ _ fact285 fact15 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact403 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact404 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact252 fact26 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact405 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact255 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact406 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact214 fact35 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact407 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact264 fact36 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact408 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact409 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact408 fact4 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact410 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact411 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact412 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact413 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact414 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic111 _ _ _ _ _ _ _ _ _ _ fact411 fact35 fact412 fact3 fact413 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact415 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact416 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact415 fact17 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact417 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact418 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact417 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact419 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact418 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact420 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact417 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact421 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact422 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact423 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact422 fact26 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact424 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact425 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact424 fact27 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact426 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact427 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact428 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact429 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact422 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact430 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic9 _ _ _ fact428 fact429 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact431 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h772 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  propLogic5 _ _ fact412 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact432 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic40 _ _ _ _ _ fact426 fact427 fact430 fact431 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact433 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic51 _ _ _ fact432 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact434 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact410 fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact435 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact411 fact35 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact436 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact437 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact438 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact437 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact439 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic20 _ _ _ _ fact410 fact438 fact415 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact440 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic60 _ _ _ fact439 fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
