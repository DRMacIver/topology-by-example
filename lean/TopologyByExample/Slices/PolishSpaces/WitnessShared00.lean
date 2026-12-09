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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.DispersionPoint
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
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
theorem fact58 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → Bool)))
theorem fact59 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact51 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact60 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact61 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact60 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact62 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact63 : T0Space Bool :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact64 : TotallySeparatedSpace Bool :=
  propLogic18 _ _ _ fact17 fact63 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)))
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
theorem fact94 : ¬(Subsingleton Circle) :=
  have _h163 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact95 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic10 _ _ _ fact67 fact94 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact96 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact97 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic8 _ _ _ fact96 fact92 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact98 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact99 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact100 : LocallyCompactSpace Circle :=
  propLogic13 _ _ _ fact81 fact72 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Circle)))
theorem fact101 : LocallyPathConnectedSpace Circle :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact102 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Circle)))
theorem fact103 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact104 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact105 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic10 _ _ _ fact96 fact94 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Circle)))
theorem fact106 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic24 _ _ _ fact99 fact92 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact107 : TopologicalSpace.SeparableSpace Circle :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Circle)))
theorem fact108 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact109 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic25 _ _ _ fact101 fact92 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact110 : ¬(TotallySeparatedSpace Circle) :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact111 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic19 _ _ _ _ fact89 fact75 fact90 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact112 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic26 _ _ _ _ _ fact70 fact82 fact71 fact98 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact113 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact114 : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact115 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
theorem fact116 : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact117 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact118 : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact119 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact120 : RegularSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact121 : ¬(IndiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact122 : ¬(PreirreducibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic27 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact123 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic25 _ _ _ fact113 fact116 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact124 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic28 _ _ _ _ fact113 fact122 fact123 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (h3 := h3))
theorem fact125 : ¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact126 : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact127 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic3 _ _ _ fact126 fact115 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact128 : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact129 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
theorem fact130 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact131 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact132 : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact133 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogic29 _ _ _ _ fact118 fact131 fact132 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact134 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic30 _ _ _ _ fact113 fact131 fact132 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact135 : LindelofSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact136 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic31 _ _ _ fact135 fact115 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact137 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact138 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic32 _ _ _ _ fact131 fact114 fact122 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact139 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic18 _ _ _ fact130 fact114 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact140 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic33 _ _ _ _ _ fact118 fact130 fact139 fact132 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
theorem fact141 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
theorem fact142 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact143 : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic31 _ _ _ fact118 fact128 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact144 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic34 _ _ _ fact114 fact130 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact145 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact146 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic31 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact147 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
theorem fact148 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
theorem fact149 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact150 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
theorem fact151 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact147 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact152 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact153 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
theorem fact154 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact155 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
theorem fact156 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact157 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
theorem fact158 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact159 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact160 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact161 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h266 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic29 _ _ _ _ fact152 fact160 fact161 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact163 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact164 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact165 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact166 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact167 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h278 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h277 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic27 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact151 fact163 h278
  exact h277
theorem fact168 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic35 _ _ _ _ _ fact159 fact149 fact165 fact161 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact169 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic36 _ _ _ fact151 fact161 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact170 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact171 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
theorem fact172 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic10 _ _ _ fact147 fact161 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact173 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact174 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic21 _ _ _ fact154 fact173 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact175 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic37 _ _ _ fact158 fact166 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact176 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact177 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact178 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic31 _ _ _ fact152 fact164 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact179 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact180 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact181 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact182 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact183 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact182 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact184 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact181 fact183 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact185 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact186 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact180 fact183 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact187 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact188 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact189 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact190 : TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact191 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact192 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact193 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact194 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h319 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  propLogic5 _ _ fact191 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact195 : ¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogic29 _ _ _ _ fact188 fact193 fact194 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact196 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact185 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact197 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact182 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact198 : LindelofSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact199 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact200 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic13 _ _ _ fact181 fact183 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact201 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact202 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact203 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic35 _ _ _ _ _ fact192 fact184 fact197 fact194 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact204 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic36 _ _ _ fact187 fact194 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact205 : ¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact206 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic38 _ _ _ fact189 fact205 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Set.Ico (0 : ℝ) 1)) (h2 := h2))
theorem fact207 : ¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic10 _ _ _ fact179 fact194 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact208 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic37 _ _ _ fact180 fact198 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact209 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic21 _ _ _ fact180 fact208 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact210 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact211 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic5 _ _ fact210 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact212 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic31 _ _ _ fact188 fact196 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact213 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact214 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact215 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact216 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic39 _ _ _ fact214 fact215 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact3 fact216 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact218 : BaireSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact219 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact220 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact221 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h365 : Nonempty (ℕ → Bool) := inferInstance
  have _h366 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic40 _ _ _ fact220 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact222 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact44 fact215 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact223 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact224 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact225 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact226 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact227 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact46 fact226 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact228 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact229 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact225 fact228 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact230 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact20 fact229 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact231 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact232 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact45 fact231 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact233 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact234 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h390 : Nonempty (ℕ → Bool) := inferInstance
  have _h391 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ _ _ fact233 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact235 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic42 _ _ _ _ _ _ fact227 fact230 fact232 fact218 fact234 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact236 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic37 _ _ _ fact214 fact215 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact237 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact238 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact33 fact237 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact239 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact240 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic43 _ _ _ _ _ fact8 fact239 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact241 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact18 fact236 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact242 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic13 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact243 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h409 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic44 _ _ fact29 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact244 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact245 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic45 _ _ _ fact30 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact246 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h416 : Nonempty (ℕ → Bool) := inferInstance
  have _h417 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic45 _ _ _ fact43 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact247 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact248 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic46 _ _ _ fact47 fact247 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact249 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h422 : Nonempty (ℕ → Bool) := inferInstance
  have _h423 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic47 _ _ _ fact54 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact250 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h426 : Nonempty (ℕ → Bool) := inferInstance
  have _h427 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic45 _ _ _ fact55 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact251 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact252 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact57 fact251 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact253 : T1Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact254 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact214 fact253 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact255 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact59 fact254 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact256 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic34 _ _ _ fact225 fact253 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact257 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic39 _ _ _ fact61 fact256 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact258 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic19 _ _ _ _ fact230 fact224 fact238 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact259 : CompactSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.compactSpace
theorem fact260 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.metrizableSpace
theorem fact261 : WeaklyLocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidSquare :=
  propLogic13 _ _ _ fact260 fact261 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidSquare)))
theorem fact263 : PerfectlyNormalSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact264 : CompletelyNormalSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidSquare)))
theorem fact265 : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.fixedPointProperty
theorem fact266 : PreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact267 : ContractibleSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.contractibleSpace
theorem fact268 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_hasCountableDispersionSet
theorem fact269 : ¬(Countable TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact270 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.rigidSpace
theorem fact271 : T2Space TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidSquare)))
theorem fact272 : T1Space TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidSquare)))
theorem fact273 : CountablyCompactSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact274 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidSquare)))
theorem fact275 : SecondCountableTopology TopologyByExample.RigidSquare :=
  propLogic21 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact276 : TopologicalSpace.SeparableSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidSquare)))
theorem fact277 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidSquare) :=
  propLogic5 _ _ fact268 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact278 : ¬(Subsingleton TopologyByExample.RigidSquare) :=
  have _h473 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic5 _ _ fact277 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidSquare)))
theorem fact279 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidSquare) :=
  propLogic48 _ _ _ _ _ fact270 fact272 fact276 fact278 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact280 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.finiteDimensionalSpace
theorem fact281 : RegularSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidSquare)))
theorem fact282 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic22 _ _ _ _ fact280 fact275 fact281 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact283 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) := TopologyByExample.RigidSquare.not_dimAtMostOneSpace
theorem fact284 : FirstCountableTopology TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact285 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidSquare) :=
  propLogic49 _ _ _ _ _ fact259 fact271 fact284 fact269 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidSquare)))
theorem fact286 : ¬(DiscreteTopology TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RigidSquare)))
theorem fact287 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact288 : SigmaCompactSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact289 : LindelofSpace TopologyByExample.RigidSquare :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact290 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := by
  have h493 : (SecondCountableTopology TopologyByExample.RigidSquare) → (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidSquare
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidSquare := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare)
  have h492 : ¬(∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidSquare) (∃ o : LinearOrder TopologyByExample.RigidSquare, @OrderTopology TopologyByExample.RigidSquare _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidSquare) fact275 fact287 h493
  exact h492
theorem fact291 : LocallyCompactSpace TopologyByExample.RigidSquare :=
  propLogic13 _ _ _ fact281 fact261 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidSquare)))
theorem fact292 : LocallyConnectedSpace TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.locallyConnectedSpace
theorem fact293 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidSquare :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidSquare)))
theorem fact294 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic5 _ _ fact268 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidSquare)))
theorem fact295 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidSquare) :=
  propLogic50 _ _ _ _ fact259 fact271 fact294 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact296 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidSquare) :=
  propLogic36 _ _ _ fact293 fact278 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidSquare)))
theorem fact297 : ¬(TotallySeparatedSpace TopologyByExample.RigidSquare) :=
  propLogic5 _ _ fact294 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidSquare)))
theorem fact298 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidSquare :=
  propLogic19 _ _ _ _ fact275 fact264 fact282 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidSquare)))
theorem fact299 : ¬(ZeroDimensionalSpace TopologyByExample.RigidSquare) :=
  propLogic24 _ _ _ fact289 fact283 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RigidSquare)))
theorem fact300 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact301 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact302 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic13 _ _ _ fact300 fact302 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact304 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact3 fact303 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact305 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact306 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact307 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact306 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact308 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ _ fact305 fact307 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact309 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic46 _ _ _ fact30 fact308 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact310 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact311 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic13 _ _ _ fact310 fact302 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact312 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact42 fact311 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact313 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic45 _ _ _ fact47 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact314 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact315 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact316 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic5 _ _ fact315 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact317 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic50 _ _ _ _ fact301 fact314 fact316 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact318 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic40 _ _ _ fact317 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact319 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact320 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact321 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact57 fact320 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact322 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact323 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic51 _ _ _ fact61 fact322 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact73 fact3 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact325 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic13 _ _ _ fact79 fact31 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact326 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact90 fact33 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact327 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact85 fact34 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact328 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic53 _ _ _ fact93 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact329 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact86 fact35 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact330 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact84 fact38 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ fact97 fact30 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact332 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact100 fact42 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact333 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ fact43 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact334 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact89 fact20 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact335 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact107 fact57 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact336 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact80 fact46 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact337 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact83 fact24 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact338 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic52 _ _ _ fact111 fact66 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact339 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact340 : ¬(Finite ℕ) :=
  have h579 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h579
  (by
    let X := ℕ
    let h_infinite := h579
    exact (Infinite.not_finite))
theorem fact341 : ¬(CompactSpace ℕ) :=
  propLogic3 _ _ _ fact339 fact340 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact342 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact341 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact343 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ fact342 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact344 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact345 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact344 fact344 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact346 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact347 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact346 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic51 _ _ _ fact345 fact347 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact349 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact350 : Countable ℕ :=
  have h596 : Countable ℕ := inferInstance
  let : Countable ℕ := h596
  (by
    let X := ℕ
    let h_countable := h596
    exact (inferInstance))
theorem fact351 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact352 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact351 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact353 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact354 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact353 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact355 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic57 _ _ _ _ fact341 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact356 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h605 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic58 _ _ _ _ _ fact347 fact352 fact354 fact355 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact357 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic39 _ _ _ fact349 fact356 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact358 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact359 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact358 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact360 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact359 fact359 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact361 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact362 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic51 _ _ _ fact360 fact361 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact363 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact364 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact363 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact365 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact340 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact366 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic7 _ _ fact365 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact367 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ fact366 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact368 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact369 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact368 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact370 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact371 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact372 : SecondCountableTopology ℕ :=
  propLogic21 _ _ _ fact371 fact351 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact373 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic1 _ _ fact372 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact374 : LindelofSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact375 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ fact374 fact354 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact376 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact375 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact377 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic51 _ _ _ fact370 fact376 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact378 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact379 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact378 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact380 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact341 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact381 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact380 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
theorem fact382 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ fact381 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact383 : ¬(PreconnectedSpace ℕ) :=
  propLogic3 _ _ _ fact339 fact365 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact384 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact383 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact385 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ fact384 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact386 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact387 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h656 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h657 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic60 _ _ fact386 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact388 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact387 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact389 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact365 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact390 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ fact389 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact391 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact344 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact392 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact393 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact392 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact394 : LindelofSpace ℝ :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact395 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic37 _ _ _ fact391 fact394 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact396 : SecondCountableTopology ℝ :=
  propLogic21 _ _ _ fact391 fact395 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact397 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic56 _ _ fact396 fact396 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact398 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic51 _ _ _ fact397 fact373 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact399 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact395 fact395 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact400 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic51 _ _ _ fact399 fact352 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact401 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact341 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact402 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic40 _ _ _ fact401 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact403 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact386 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact404 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h690 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h691 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact403 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact405 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact404 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact406 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact407 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact408 : ¬(Subsingleton ℝ) :=
  have _h698 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact409 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic36 _ _ _ fact406 fact408 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact410 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h701 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h702 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact409 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact411 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact410 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact412 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact413 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h709 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h710 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact412 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact414 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact413 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact415 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact391 fact391 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact416 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact417 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact418 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact397 fact417 fact360 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact419 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact371 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact420 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact421 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact422 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ _ _ fact373 fact421 fact361 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact423 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic51 _ _ _ fact418 fact422 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact424 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact425 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact426 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact427 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic31 _ _ _ fact424 fact426 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact428 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h739 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h740 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact427 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact429 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic45 _ _ _ fact428 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
