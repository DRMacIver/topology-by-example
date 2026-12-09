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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManifoldArcs
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
public import TopologyByExample.Theorems.TangentDiscArcs
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact1 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact2 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact3 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact2 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact4 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact5 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
theorem fact6 : Finite Bool :=
  have h13 : Finite Bool := inferInstance
  let : Finite Bool := h13
  (by
    let X := Bool
    let h_finite := h13
    exact (inferInstance))
theorem fact7 : CompactSpace Bool :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact8 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact7 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact9 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact10 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h17 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h16 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact9 h17
    exact h16
theorem fact11 : ¬(Subsingleton Bool) :=
  have h21 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h21
  (by
    let X := Bool
    let h_nontrivial := h21
    exact (not_subsingleton X))
theorem fact12 : ¬(PreconnectedSpace Bool) :=
  propLogic3 _ _ _ fact1 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic4 _ _ fact12 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic4 _ _ fact14 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact16 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact17 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact18 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact17 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact19 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact20 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact19 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact21 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact22 : T2Space Bool :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact23 : T1Space Bool :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact24 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact23 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact25 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact26 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact27 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact28 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact29 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact30 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact28 fact29 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact31 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h57 : Nonempty (ℕ → Bool) := inferInstance
  propLogic9 _ _ _ _ _ _ fact8 fact18 fact20 fact24 fact30 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact32 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact33 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact34 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact35 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact36 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic10 _ _ _ fact25 fact11 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact37 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic11 _ _ _ _ fact36 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact38 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact39 : RegularSpace Bool :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact40 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact39 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact41 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact7 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact42 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact43 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact12 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact44 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact21 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact45 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact22 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact46 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact7 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact47 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ _ _ fact45 fact4 fact46 fact0 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact48 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact49 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact50 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact51 : TotallyDisconnectedSpace Bool :=
  propLogic16 _ _ _ _ fact7 fact49 fact50 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact52 : TopologyByExample.PunctiformSpace Bool :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact53 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact54 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ _ _ fact18 fact3 fact20 fact29 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact55 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact56 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact57 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact56 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact59 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (ℕ → Bool)))
theorem fact60 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact51 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact61 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact62 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact61 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact63 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact64 : TotallySeparatedSpace Bool :=
  propLogic18 _ _ _ fact63 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact65 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact64 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact66 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic19 _ _ _ _ fact20 fact10 fact33 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact67 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact68 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact69 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact70 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact71 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact72 : WeaklyLocallyCompactSpace Circle :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact73 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic13 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact74 : PerfectlyNormalSpace Circle :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact75 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact76 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact77 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact78 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact79 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact80 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact81 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact82 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact83 : TopologicalSpace.SeparableSpace Circle :=
  propLogic20 _ _ _ fact82 fact70 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact84 : SecondCountableTopology Circle :=
  propLogic21 _ _ _ fact71 fact83 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact85 : RegularSpace Circle :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact86 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic22 _ _ _ _ fact81 fact84 fact85 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact87 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact88 : ¬(DiscreteTopology Circle) :=
  propLogic23 _ _ _ fact70 fact87 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
theorem fact89 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact90 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact91 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic6 _ _ fact90 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact92 : ¬(Subsingleton Circle) :=
  have _h153 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact93 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic10 _ _ _ fact67 fact92 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact94 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact95 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact96 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic8 _ _ _ fact95 fact88 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact97 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact98 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact99 : LocallyCompactSpace Circle :=
  propLogic20 _ _ _ fact82 fact70 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact100 : LocallyConnectedSpace Circle :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact101 : LocallyPathConnectedSpace Circle :=
  propLogic2 _ _ fact98 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact103 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact104 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact105 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic24 _ _ _ fact98 fact88 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact106 : SigmaCompactSpace Circle :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact107 : T2Space Circle :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact108 : T1Space Circle :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact109 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact110 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic25 _ _ _ fact101 fact88 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact111 : ¬(TotallySeparatedSpace Circle) :=
  propLogic5 _ _ fact109 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact112 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic19 _ _ _ _ fact84 fact75 fact86 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact113 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic26 _ _ _ _ _ fact70 fact107 fact71 fact97 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact114 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact115 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact116 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact117 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact118 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact119 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact116 fact118 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact120 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact121 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact117 fact120 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact122 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact123 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact124 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
theorem fact125 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact126 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact125 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact127 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact128 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact129 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact130 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic27 _ _ _ _ fact123 fact128 fact129 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact131 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact132 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact133 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h213 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h212 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact123 fact125 h213
  exact h212
theorem fact134 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact135 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic28 _ _ _ _ _ fact127 fact119 fact134 fact124 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact136 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact137 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic29 _ _ _ fact123 fact126 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact138 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic30 _ _ _ _ fact115 fact127 fact137 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact139 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
theorem fact140 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic31 _ _ _ fact128 fact137 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact141 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact142 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic21 _ _ _ fact116 fact141 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact143 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic32 _ _ _ fact136 fact129 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact145 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact146 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic29 _ _ _ fact123 fact132 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact147 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact148 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact149 : CompactSpace Unit :=
  propLogic33 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact150 : Subsingleton Unit := inferInstance
theorem fact151 : DiscreteTopology Unit :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact153 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact154 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact155 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact156 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact157 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact158 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact159 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact160 : Finite Unit :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact161 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact162 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
theorem fact163 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h263 : Nonempty Unit := inferInstance
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact164 : LocallyCompactSpace Unit :=
  propLogic20 _ _ _ fact158 fact149 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact165 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact166 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic34 _ _ fact163 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact167 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact168 : TopologyByExample.PunctiformSpace Unit :=
  propLogic35 _ _ _ fact148 fact167 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact169 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact170 : TopologicalSpace.SeparableSpace Unit :=
  propLogic20 _ _ _ fact158 fact149 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Unit)))
theorem fact171 : SigmaCompactSpace Unit :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact172 : T2Space Unit :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact173 : T1Space Unit :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact174 : TotallyDisconnectedSpace Unit :=
  propLogic16 _ _ _ _ fact149 fact172 fact168 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact175 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic19 _ _ _ _ fact169 fact155 fact157 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact176 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
theorem fact177 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
theorem fact178 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact179 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h290 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h291 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic36 _ _ fact178 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact180 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact181 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact180 fact180 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact182 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact183 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact182 fact182 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact184 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact185 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact187 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact188 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact189 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact188 fact188 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact190 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact191 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact192 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact193 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact194 : ¬(Subsingleton ℝ) :=
  have _h312 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact193 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact195 : ¬(DiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact196 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h315 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic38 _ _ fact195 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact197 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact198 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact199 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact200 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact201 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact202 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact203 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact202 fact195 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic36 _ _ fact203 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact205 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact202 fact202 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
theorem fact206 : LocallyCompactSpace ℝ :=
  propLogic39 _ _ _ fact192 fact187 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact207 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact206 fact206 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact208 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact209 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact210 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact209 fact209 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact211 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact212 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic40 _ _ fact211 fact211 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact213 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact214 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h338 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h339 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic41 _ _ fact213 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact215 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic42 _ _ _ fact187 fact213 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact216 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h344 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h345 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic41 _ _ fact215 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact217 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact218 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact217 fact194 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact219 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h350 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h351 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic36 _ _ fact218 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact220 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact221 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact220 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact222 : LindelofSpace ℝ :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact223 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic20 _ _ _ fact182 fact222 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact224 : SecondCountableTopology ℝ :=
  propLogic21 _ _ _ fact182 fact223 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact225 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic37 _ _ fact224 fact224 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact226 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact223 fact223 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact227 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic37 _ _ fact221 fact221 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact228 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact213 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact229 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h370 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h371 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic36 _ _ fact228 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact230 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic32 _ _ _ fact191 fact194 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact231 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h376 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h377 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic36 _ _ fact230 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact232 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact233 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h382 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h383 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic36 _ _ fact232 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact234 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact225 fact185 fact189 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact235 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact236 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic29 _ _ _ fact192 fact235 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact237 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h392 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h393 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic36 _ _ fact236 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact238 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact239 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact240 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact241 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact242 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact243 : CountablyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact244 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.PolCompactum)))
theorem fact245 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic21 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact246 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact247 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic43 _ _ _ _ fact245 fact246 fact242 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact248 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact249 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact250 : T2Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact251 : T1Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact252 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic44 _ _ _ _ _ fact249 fact246 fact251 fact248 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact253 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact254 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolCompactum)))
theorem fact255 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact256 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact257 : BaireSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact258 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact259 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact260 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact261 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact262 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact263 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact264 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact265 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact266 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact267 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact258 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact268 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact269 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact270 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact271 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact272 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact273 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact274 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h441 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact275 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic27 _ _ _ _ fact264 fact273 fact274 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact276 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact277 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact278 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact279 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact280 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact281 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact282 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic25 _ _ _ fact280 fact267 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact284 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact285 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact286 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact278 fact267 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact287 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic20 _ _ _ fact260 fact277 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact288 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic21 _ _ _ fact260 fact287 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact289 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact271 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact290 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact291 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic19 _ _ _ _ fact288 fact262 fact265 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact292 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact277 fact266 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact293 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact294 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact295 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
  propLogic3 _ _ _ fact293 fact294 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact296 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact297 : CountablyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact298 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact299 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact300 : BaireSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact297 fact299 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact301 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact302 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact298 fact301 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact303 : PerfectlyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact304 : CompletelyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact305 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact306 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact307 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact308 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact309 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic20 _ _ _ fact308 fact296 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact310 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic21 _ _ _ fact298 fact309 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact311 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic22 _ _ _ _ fact307 fact310 fact299 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact312 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact313 : ¬(Finite TopologyByExample.RealProjectivePlane) := TopologyByExample.RealProjectivePlane.not_finite
theorem fact314 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic23 _ _ _ fact296 fact313 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact315 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact316 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact317 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact318 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact319 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact320 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic20 _ _ _ fact308 fact296 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact321 : LocallyPathConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact322 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact323 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact324 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  propLogic28 _ _ _ _ _ fact322 fact300 fact323 fact317 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact325 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact315 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact326 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic30 _ _ _ _ fact296 fact322 fact325 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact327 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact295 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact328 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic24 _ _ _ fact319 fact314 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact329 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic25 _ _ _ fact321 fact314 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact330 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact331 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic19 _ _ _ _ fact310 fact304 fact311 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact332 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic26 _ _ _ _ _ fact296 fact322 fact298 fact318 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact333 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact334 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact335 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact336 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact337 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact338 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic21 _ _ _ fact334 fact337 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact339 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact340 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic45 _ _ _ _ fact338 fact336 fact339 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact341 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact342 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic43 _ _ _ _ fact338 fact341 fact340 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact343 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact344 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact345 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact346 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact347 : T2Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact348 : T1Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact347 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact349 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
