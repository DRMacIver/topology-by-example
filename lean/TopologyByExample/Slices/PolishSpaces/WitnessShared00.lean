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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
theorem fact80 : SigmaCompactSpace Circle :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact81 : RegularSpace Circle :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact82 : T2Space Circle :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact83 : T1Space Circle :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact84 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact85 : TopologyByExample.DimAtMostOneSpace Circle :=
  propLogic20 _ _ _ _ _ fact80 fact81 fact83 fact84 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (Circle)))
theorem fact86 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact87 : CountablyCompactSpace Circle :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact88 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
theorem fact89 : SecondCountableTopology Circle :=
  propLogic21 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
theorem fact90 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic22 _ _ _ _ fact86 fact89 fact81 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact91 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact92 : ¬(DiscreteTopology Circle) :=
  propLogic23 _ _ _ fact70 fact91 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
theorem fact93 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact94 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact95 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact96 : ¬(Subsingleton Circle) :=
  have _h163 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact97 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic10 _ _ _ fact67 fact96 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact98 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact99 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic8 _ _ _ fact98 fact92 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact100 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact101 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact102 : LocallyCompactSpace Circle :=
  propLogic13 _ _ _ fact81 fact72 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Circle)))
theorem fact103 : LocallyPathConnectedSpace Circle :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact104 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Circle)))
theorem fact105 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact106 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact107 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact108 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic24 _ _ _ fact101 fact92 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact109 : TopologicalSpace.SeparableSpace Circle :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Circle)))
theorem fact110 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic25 _ _ _ fact103 fact92 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact112 : ¬(TotallySeparatedSpace Circle) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact113 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic19 _ _ _ _ fact89 fact75 fact90 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact114 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic26 _ _ _ _ _ fact70 fact82 fact71 fact100 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact115 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact116 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact117 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact118 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact119 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact120 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact117 fact119 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact121 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact122 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact123 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact124 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact125 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
theorem fact126 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact127 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact126 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact128 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact129 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact130 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact131 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic27 _ _ _ _ fact124 fact129 fact130 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact132 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact133 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact134 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h219 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h218 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact124 fact126 h219
  exact h218
theorem fact135 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact136 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic28 _ _ _ _ _ fact128 fact120 fact135 fact125 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact137 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact138 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic29 _ _ _ fact124 fact127 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact139 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic30 _ _ _ _ fact116 fact128 fact138 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact140 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
theorem fact141 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic31 _ _ _ fact129 fact138 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact142 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact143 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic21 _ _ _ fact117 fact142 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact144 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic32 _ _ _ fact137 fact130 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact146 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact147 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic29 _ _ _ fact124 fact133 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact148 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact149 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact150 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic13 _ _ _ fact148 fact150 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact151 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact153 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact154 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact155 : CompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact149 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact156 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact148 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact157 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact158 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact159 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact160 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact161 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact160 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact162 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact163 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact164 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact165 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact166 : SecondCountableTopology unitInterval :=
  propLogic21 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact167 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic1 _ _ fact166 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact168 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact169 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic33 _ _ _ _ fact167 fact158 fact168 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact170 : RegularSpace unitInterval :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact171 : RegularSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact170 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact172 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic34 _ _ _ _ fact167 fact171 fact169 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact173 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact174 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact175 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact176 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic7 _ _ fact175 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact177 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact178 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact179 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact180 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic8 _ _ _ fact179 fact176 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact181 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact182 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact149 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact183 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact171 fact182 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact184 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact185 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact186 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact187 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic35 _ _ _ fact186 fact160 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact188 : T2Space unitInterval :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact189 : T2Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact188 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact190 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact149 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact191 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic28 _ _ _ _ _ fact189 fact153 fact190 fact162 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact192 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact193 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact194 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact193 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact195 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact196 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact195 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact197 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic25 _ _ _ fact185 fact196 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact197 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact199 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact198 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact200 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact201 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact175 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact202 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact203 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact202 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact204 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact205 : T1Space unitInterval :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact206 : T1Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact205 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact207 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact208 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact207 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact209 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact208 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact210 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact208 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact211 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact210 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact212 : T0Space unitInterval :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact213 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic32 _ _ _ fact212 fact210 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact214 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact213 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact215 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact216 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact217 : CompactSpace Unit :=
  propLogic36 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact218 : Subsingleton Unit := inferInstance
theorem fact219 : DiscreteTopology Unit :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact220 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact221 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact222 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact223 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact224 : PreconnectedSpace Unit :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
theorem fact225 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact226 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact227 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact228 : Finite Unit :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact229 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact230 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
theorem fact231 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h373 : Nonempty Unit := inferInstance
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact232 : LocallyCompactSpace Unit :=
  propLogic37 _ _ _ fact224 fact216 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
theorem fact233 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact234 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic38 _ _ fact231 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact235 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact236 : TopologyByExample.PunctiformSpace Unit :=
  propLogic39 _ _ _ fact216 fact235 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact237 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact228 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact238 : TopologicalSpace.SeparableSpace Unit :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact239 : SigmaCompactSpace Unit :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact240 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact241 : T1Space Unit :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact242 : TotallyDisconnectedSpace Unit :=
  propLogic21 _ _ _ fact216 fact240 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact243 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic19 _ _ _ _ fact237 fact223 fact226 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact244 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
theorem fact245 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
theorem fact246 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact247 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h400 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h401 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic40 _ _ fact246 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact248 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact249 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact248 fact248 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact250 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact251 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact250 fact250 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact252 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact253 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact254 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact255 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact256 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact257 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact256 fact256 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact258 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact259 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact260 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact261 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact262 : ¬(Subsingleton ℝ) :=
  have _h422 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact261 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact263 : ¬(DiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact260 fact262 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact264 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h425 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic42 _ _ fact263 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact265 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact266 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact267 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact268 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact269 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact270 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact271 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact270 fact263 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact272 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic40 _ _ fact271 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact273 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact270 fact270 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
theorem fact274 : LocallyCompactSpace ℝ :=
  propLogic37 _ _ _ fact260 fact255 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact275 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact274 fact274 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact276 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact277 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact278 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact277 fact277 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact279 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact280 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic43 _ _ fact279 fact279 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact281 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact282 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h448 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h449 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic44 _ _ fact281 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact283 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic45 _ _ _ fact255 fact281 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact284 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h454 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h455 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic44 _ _ fact283 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact285 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact286 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact285 fact262 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact287 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h460 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h461 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic40 _ _ fact286 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact288 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact289 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact288 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact290 : LindelofSpace ℝ :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact291 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic46 _ _ _ fact250 fact290 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact292 : SecondCountableTopology ℝ :=
  propLogic21 _ _ _ fact250 fact291 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact293 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic41 _ _ fact292 fact292 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact294 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact291 fact291 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact295 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic41 _ _ fact289 fact289 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact296 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact297 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h480 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h481 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic40 _ _ fact296 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact298 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic32 _ _ _ fact259 fact262 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h486 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h487 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic40 _ _ fact298 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact300 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact296 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact301 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h492 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h493 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic40 _ _ fact300 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact302 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact293 fact253 fact257 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact303 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact246 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact304 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic29 _ _ _ fact260 fact303 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact305 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h502 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h503 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic40 _ _ fact304 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact306 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact307 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact308 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact309 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ fact307 fact308 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact310 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact311 : CountablyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact312 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.PolCompactum)))
theorem fact313 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic21 _ _ _ fact311 fact312 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact314 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact315 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic34 _ _ _ _ fact313 fact314 fact310 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact316 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact317 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact318 : T2Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact319 : T1Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact320 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic47 _ _ _ _ _ fact317 fact314 fact319 fact316 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact321 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact322 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolCompactum)))
theorem fact323 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact325 : BaireSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact326 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact327 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact328 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact329 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact330 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact331 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact332 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact333 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact334 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact335 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact336 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact337 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact338 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact339 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact340 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact341 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact342 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h551 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic5 _ _ fact338 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact343 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic27 _ _ _ _ fact332 fact341 fact342 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact344 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact345 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact346 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact347 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact348 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact349 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact350 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic25 _ _ _ fact348 fact335 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact352 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact353 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact354 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact346 fact335 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact355 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic46 _ _ _ fact328 fact345 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact356 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic21 _ _ _ fact328 fact355 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact357 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact339 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact358 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact359 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic19 _ _ _ _ fact356 fact330 fact333 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact360 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact345 fact334 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact361 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact362 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact363 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact364 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact365 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact366 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic21 _ _ _ fact362 fact365 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact367 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact368 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic33 _ _ _ _ fact366 fact364 fact367 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact369 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact370 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic34 _ _ _ _ fact366 fact369 fact368 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact371 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact372 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact373 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact374 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact375 : T2Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact376 : T1Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact377 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact373 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
