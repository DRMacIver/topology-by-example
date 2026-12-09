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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
public import TopologyByExample.Theorems.SmallClasses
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  (by
    let X := ℕ
    let h_infinite := h5
    exact (Infinite.not_finite))
theorem fact2 : ¬(CompactSpace ℕ) :=
  propLogic39 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic87 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic25 _ _ fact4 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic25 _ _ fact6 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact8 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact9 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact10 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact11 : ¬(PreconnectedSpace ℕ) :=
  propLogic39 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic87 _ _ fact11 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic87 _ _ fact13 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact15 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic14 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
theorem fact16 : Countable ℕ :=
  have h36 : Countable ℕ := inferInstance
  let : Countable ℕ := h36
  (by
    let X := ℕ
    let h_countable := h36
    exact (inferInstance))
theorem fact17 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact18 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic25 _ _ fact17 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact19 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic25 _ _ fact19 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact21 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic88 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact22 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h45 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic89 _ _ _ _ _ fact5 fact18 fact20 fact21 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact23 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact24 : SecondCountableTopology ℕ :=
  propLogic4 _ _ _ fact6 fact17 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact25 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic25 _ _ fact24 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact26 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact27 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact26 fact20 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact28 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic31 _ _ fact10 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact29 : T2Space ℕ :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact30 : T1Space ℕ :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact31 : T1Space (ℕ → ℕ) :=
  propLogic25 _ _ fact30 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact32 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic90 _ _ _ _ fact20 fact25 fact31 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact33 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact34 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact35 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic11 _ _ _ fact34 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact36 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic91 _ _ _ _ fact35 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact37 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact38 : T0Space ℕ :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact39 : TotallySeparatedSpace ℕ :=
  propLogic52 _ _ _ fact19 fact38 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact40 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact41 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic25 _ _ fact40 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact42 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact43 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic92 _ _ fact21 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact44 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic40 _ _ _ fact11 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact45 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact46 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact47 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic50 _ _ _ _ _ fact20 fact5 fact25 fact28 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
theorem fact48 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic31 _ _ fact10 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact49 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic93 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact50 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic21 _ _ _ fact16 fact30 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact51 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic25 _ _ fact50 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact52 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact25 fact9 fact23 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact53 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic93 _ _ fact2 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact54 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact55 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact57 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic25 _ _ fact56 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact58 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact59 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
theorem fact60 : Finite Bool :=
  have h119 : Finite Bool := inferInstance
  let : Finite Bool := h119
  (by
    let X := Bool
    let h_finite := h119
    exact (inferInstance))
theorem fact61 : CompactSpace Bool :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact62 : CompactSpace (ℕ → Bool) :=
  propLogic25 _ _ fact61 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact63 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact64 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h123 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h122 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact63 h123
    exact h122
theorem fact65 : ¬(Subsingleton Bool) :=
  have h127 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h127
  (by
    let X := Bool
    let h_nontrivial := h127
    exact (not_subsingleton X))
theorem fact66 : ¬(PreconnectedSpace Bool) :=
  propLogic39 _ _ _ fact55 fact65 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact67 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic87 _ _ fact66 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact68 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic7 _ _ fact66 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact69 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic87 _ _ fact68 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact70 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic14 _ _ fact69 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
theorem fact71 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact72 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic25 _ _ fact71 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact73 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact74 : SecondCountableTopology (ℕ → Bool) :=
  propLogic25 _ _ fact73 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact75 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact76 : T2Space Bool :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact77 : T1Space Bool :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact78 : T1Space (ℕ → Bool) :=
  propLogic25 _ _ fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact79 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact80 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact81 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact82 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact83 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic31 _ _ fact65 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact84 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact85 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h163 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ _ _ _ _ fact62 fact72 fact74 fact78 fact84 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact86 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact87 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact88 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact89 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact90 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic8 _ _ _ fact79 fact65 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact91 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic91 _ _ _ _ fact90 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
theorem fact92 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact93 : RegularSpace Bool :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact94 : RegularSpace (ℕ → Bool) :=
  propLogic25 _ _ fact93 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact95 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ fact61 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact96 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact94 fact95 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact97 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic40 _ _ _ fact66 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact98 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic25 _ _ fact75 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact99 : T2Space (ℕ → Bool) :=
  propLogic25 _ _ fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact100 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ fact61 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact101 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic46 _ _ _ _ _ fact99 fact58 fact100 fact54 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact102 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact103 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact104 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact105 : TotallyDisconnectedSpace Bool :=
  propLogic28 _ _ _ _ fact61 fact103 fact104 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact106 : TopologyByExample.PunctiformSpace Bool :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact107 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
theorem fact108 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic50 _ _ _ _ _ fact72 fact57 fact74 fact83 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact109 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic31 _ _ fact65 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact110 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact111 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic25 _ _ fact110 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact112 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → Bool)))
theorem fact113 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic25 _ _ fact105 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact114 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact115 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic25 _ _ fact114 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact116 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact117 : T0Space Bool :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact118 : TotallySeparatedSpace Bool :=
  propLogic52 _ _ _ fact71 fact117 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)))
theorem fact119 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic25 _ _ fact118 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact120 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact74 fact64 fact87 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact121 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact122 : BaireSpace Bool :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact123 : PerfectlyNormalSpace Bool :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact124 : CompletelyNormalSpace Bool :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact125 : ¬(ContractibleSpace Bool) :=
  propLogic14 _ _ fact68 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact126 : Countable Bool :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact127 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact128 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact129 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact130 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact131 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic47 _ _ _ fact116 fact79 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact132 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h254 : (DiscreteTopology Bool) → (Countable Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1 h2
      let : DiscreteTopology Bool := h1
      let : Countable Bool := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h253 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic24 (Countable Bool) (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact55 fact126 h254
    exact h253
theorem fact133 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact134 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact135 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic48 _ _ fact131 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact136 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic8 _ _ _ fact81 fact65 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Bool)))
theorem fact137 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact138 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic12 _ _ _ _ fact73 fact124 fact127 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact139 : WeaklyLocallyCompactSpace Bool :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact140 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact141 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact142 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact143 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact140 fact142 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact144 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact143 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact145 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact146 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact147 : CompactSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact141 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact148 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact140 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact149 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact150 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact151 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact152 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact153 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact152 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact154 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact155 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact156 : CountablyCompactSpace unitInterval :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact157 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact158 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact159 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic25 _ _ fact158 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact160 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact161 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic84 _ _ _ _ fact159 fact150 fact160 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact162 : RegularSpace unitInterval :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact163 : RegularSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact162 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact164 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic85 _ _ _ _ fact159 fact163 fact161 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact165 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact164 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact166 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
theorem fact167 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact166 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (unitInterval)))
theorem fact168 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic31 _ _ fact167 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact169 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact170 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact171 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact172 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic9 _ _ _ fact171 fact168 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact173 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact174 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic38 _ _ fact141 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact175 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ _ fact163 fact174 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact176 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact177 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact178 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact179 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic94 _ _ _ fact178 fact152 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact180 : T2Space unitInterval :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact181 : T2Space (ℕ → unitInterval) :=
  propLogic25 _ _ fact180 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact182 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic38 _ _ fact141 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact183 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact181 fact145 fact182 fact154 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact184 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact185 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact186 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact185 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact187 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact188 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact187 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact189 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic11 _ _ _ fact177 fact188 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact190 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic87 _ _ fact189 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact191 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact190 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact192 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact193 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic31 _ _ fact167 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact194 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact195 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic25 _ _ fact194 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact196 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact168 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact197 : T1Space unitInterval :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact198 : T1Space (ℕ → unitInterval) :=
  propLogic25 _ _ fact197 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact199 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact200 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact201 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic87 _ _ fact200 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact202 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact200 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact203 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic87 _ _ fact202 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact204 : T0Space unitInterval :=
  propLogic2 _ _ fact197 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact205 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic20 _ _ _ fact204 fact202 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact206 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic87 _ _ fact205 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact207 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact208 : ¬(AlexandrovDiscrete TopologyByExample.MetricFan) :=
  propLogic14 _ _ fact207 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact209 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact210 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact211 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic14 _ _ fact210 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact212 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact213 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact214 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic26 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact215 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact216 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact217 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic24 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact218 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact219 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact220 : TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan :=
  propLogic1 _ _ _ fact219 fact217 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.MetricFan)))
theorem fact221 : ¬(DiscreteTopology TopologyByExample.MetricFan) :=
  propLogic14 _ _ fact210 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact222 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact223 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact224 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
theorem fact225 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan := TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
theorem fact226 : ¬(LocallyConnectedSpace TopologyByExample.MetricFan) :=
  propLogic70 _ _ _ fact217 fact208 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.MetricFan)))
theorem fact227 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact228 : RegularSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact229 : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_rigid
theorem fact230 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic21 _ _ _ fact216 fact223 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact231 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact232 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact233 : ¬(Subsingleton TopologyByExample.MetricFan) :=
  propLogic7 _ _ fact221 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.MetricFan)))
theorem fact234 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact235 : T1Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact236 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic21 _ _ _ fact212 fact235 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact237 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic21 _ _ _ fact216 fact235 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact238 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ _ _ fact230 fact215 fact218 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact57 fact214 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact240 : BaireSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact241 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h424 : Nonempty (ℕ → Bool) := inferInstance
  have _h425 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ _ _ fact211 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact242 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact98 fact213 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact243 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact244 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact243 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact245 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact100 fact232 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact246 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact74 fact230 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact247 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact99 fact234 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact248 : ¬(WeaklyLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h442 : Nonempty (ℕ → Bool) := inferInstance
  have _h443 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ _ _ fact210 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact249 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic14 _ _ fact248 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact250 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic95 _ _ _ _ _ _ fact245 fact246 fact247 fact240 fact249 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact251 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact87 fact218 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact252 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic45 _ _ _ _ _ fact62 fact219 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact253 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact72 fact217 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact254 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic1 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact255 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h456 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic32 _ _ fact83 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact256 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact254 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact257 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic36 _ _ _ fact84 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact258 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h463 : Nonempty (ℕ → Bool) := inferInstance
  have _h464 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic36 _ _ _ fact97 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact259 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic49 _ _ _ fact101 fact227 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact260 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h469 : Nonempty (ℕ → Bool) := inferInstance
  have _h470 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic51 _ _ _ fact108 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact261 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h473 : Nonempty (ℕ → Bool) := inferInstance
  have _h474 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic36 _ _ _ fact109 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact262 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact111 fact231 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact263 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact113 fact236 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact264 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic26 _ _ _ fact115 fact237 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact265 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic12 _ _ _ _ fact246 fact244 fact251 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact266 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact267 : BaireSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact268 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact269 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact268 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact270 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact271 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact272 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact271 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact273 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact274 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact275 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact276 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact277 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact268 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact278 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact279 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact280 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact281 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact282 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact283 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact284 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h504 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic7 _ _ fact280 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact285 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic15 _ _ _ _ fact274 fact283 fact284 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact286 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact287 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact288 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact289 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact290 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact291 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact292 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact293 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic11 _ _ _ fact290 fact277 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact294 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic14 _ _ fact293 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact295 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact296 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic10 _ _ _ fact288 fact277 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact297 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic24 _ _ _ fact270 fact287 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact298 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ _ fact270 fact297 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact299 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact281 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact300 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact299 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact301 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic12 _ _ _ _ fact298 fact272 fact275 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact302 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic10 _ _ _ fact287 fact276 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact303 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact304 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact305 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact306 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact303 fact305 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact307 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic55 _ _ _ fact57 fact306 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact308 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact309 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact310 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic14 _ _ fact309 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact311 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic9 _ _ _ fact308 fact310 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact312 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic49 _ _ _ fact84 fact311 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact313 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact314 : RegularSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic55 _ _ _ fact94 fact313 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact315 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic55 _ _ _ fact95 fact305 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact316 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic1 _ _ _ fact314 fact315 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))))
theorem fact317 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic36 _ _ _ fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact318 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact319 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact320 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact319 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact321 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic18 _ _ _ _ fact304 fact318 fact320 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact322 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic41 _ _ _ fact321 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact323 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact324 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact325 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic55 _ _ _ fact111 fact324 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact326 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact327 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic55 _ _ _ fact115 fact326 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact328 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact329 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact330 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact331 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact328 fact330 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact332 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact331 fact57 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact333 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact334 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact333 fact85 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact335 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact336 : RegularSpace Circle :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact337 : T2Space Circle :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact338 : T1Space Circle :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact339 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact340 : TopologyByExample.DimAtMostOneSpace Circle :=
  propLogic3 _ _ _ _ _ fact335 fact336 fact338 fact339 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (Circle)))
theorem fact341 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact342 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact343 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
theorem fact344 : SecondCountableTopology Circle :=
  propLogic4 _ _ _ fact342 fact343 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
theorem fact345 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact341 fact344 fact336 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact346 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact345 fact87 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact347 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact340 fact88 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact348 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact349 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic97 _ _ _ fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact350 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact341 fact89 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact351 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact339 fact92 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact352 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact353 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact354 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact355 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact356 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ _ fact329 fact355 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
theorem fact357 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic9 _ _ _ fact354 fact356 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact358 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic98 _ _ _ fact357 fact84 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact359 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic99 _ _ _ fact97 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact360 : RegularSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact336 fact94 («conditional_rule.sum-regular» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact361 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact344 fact74 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact362 : TopologicalSpace.SeparableSpace Circle :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Circle)))
theorem fact363 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact362 fact111 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact364 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact335 fact100 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact365 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact338 fact78 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact366 : PerfectlyNormalSpace Circle :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact367 : CompletelyNormalSpace Circle :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact368 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic12 _ _ _ _ fact344 fact367 fact345 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact369 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact368 fact120 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact370 : WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic96 _ _ _ fact330 fact95 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact371 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact3 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact372 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact373 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic76 _ _ fact372 fact372 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact374 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ fact373 fact5 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact375 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact376 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic26 _ _ _ fact375 fact22 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact377 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact378 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact377 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact379 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic76 _ _ fact378 fact378 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact380 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ fact379 fact23 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact381 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact382 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact381 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact383 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact28 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact384 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact385 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact384 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact386 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact387 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ fact386 fact33 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact388 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact389 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact388 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact390 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact44 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact391 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact392 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h667 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h668 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic78 _ _ fact391 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact393 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact392 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact394 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact48 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact395 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact396 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact397 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact396 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact398 : LindelofSpace ℝ :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact399 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic24 _ _ _ fact395 fact398 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact400 : SecondCountableTopology ℝ :=
  propLogic4 _ _ _ fact395 fact399 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact401 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic76 _ _ fact400 fact400 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact402 : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ fact401 fact25 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact403 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic76 _ _ fact399 fact399 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact404 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ fact403 fact18 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact405 : ¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact49 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact406 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact391 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact407 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h697 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h698 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic75 _ _ fact406 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact408 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact407 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact409 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact410 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact411 : ¬(Subsingleton ℝ) :=
  have _h705 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic7 _ _ fact410 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact412 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic20 _ _ _ fact409 fact411 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact413 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h708 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h709 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic75 _ _ fact412 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact414 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact413 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact415 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact406 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact416 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h716 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h717 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic75 _ _ fact415 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact417 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact416 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact418 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic76 _ _ fact395 fact395 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact419 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact420 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact421 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic12 _ _ _ _ fact401 fact420 fact379 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact422 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic55 _ _ _ fact421 fact52 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact423 : ¬(WeaklyLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic41 _ _ _ fact53 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
theorem fact424 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact425 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact426 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact425 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact427 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic17 _ _ _ fact424 fact426 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact428 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h740 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h741 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic75 _ _ fact427 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact429 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ fact428 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
