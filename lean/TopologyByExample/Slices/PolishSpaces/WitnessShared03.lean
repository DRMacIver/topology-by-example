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
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
public import TopologyByExample.Theorems.TangentDiscArcs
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
  propLogic3 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact3 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact2 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact4 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact6 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact7 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact6 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact8 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
theorem fact9 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
theorem fact10 : ¬(Subsingleton ℕ) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact11 : ¬(PreconnectedSpace ℕ) :=
  propLogic3 _ _ _ fact0 fact10 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact12 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact11 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact13 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic4 _ _ fact13 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact15 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
theorem fact16 : Countable ℕ :=
  have h36 : Countable ℕ := inferInstance
  let : Countable ℕ := h36
  (by
    let X := ℕ
    let h_countable := h36
    exact (inferInstance))
theorem fact17 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact18 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact17 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact19 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact20 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact19 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact21 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic57 _ _ _ _ fact2 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact22 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h45 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic58 _ _ _ _ _ fact5 fact18 fact20 fact21 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
theorem fact23 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
theorem fact24 : SecondCountableTopology ℕ :=
  propLogic21 _ _ _ fact6 fact17 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact25 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic1 _ _ fact24 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact26 : LindelofSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact27 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic13 _ _ _ fact26 fact20 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
theorem fact28 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic7 _ _ fact10 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact29 : T2Space ℕ :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact30 : T1Space ℕ :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact31 : T1Space (ℕ → ℕ) :=
  propLogic1 _ _ fact30 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact32 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic100 _ _ _ _ fact20 fact25 fact31 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
theorem fact33 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
theorem fact34 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact35 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic25 _ _ _ fact34 fact2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact36 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic11 _ _ _ _ fact35 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact37 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact38 : T0Space ℕ :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact39 : TotallySeparatedSpace ℕ :=
  propLogic18 _ _ _ fact19 fact38 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact40 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact41 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact40 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact42 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
theorem fact43 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic101 _ _ fact21 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact44 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact2 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact45 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
theorem fact46 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic14 _ _ _ fact11 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact47 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact48 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact49 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic17 _ _ _ _ _ fact20 fact5 fact25 fact28 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
theorem fact50 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact10 («conditional_rule.countable-power-scattered» (X := (ℕ)))
theorem fact51 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic59 _ _ fact2 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact52 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic34 _ _ _ fact16 fact30 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact53 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact52 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact54 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ _ _ fact25 fact9 fact23 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
theorem fact55 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact56 : Finite Bool :=
  have h111 : Finite Bool := inferInstance
  let : Finite Bool := h111
  (by
    let X := Bool
    let h_finite := h111
    exact (inferInstance))
theorem fact57 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact58 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact59 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact60 : BaireSpace Bool :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact61 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact62 : CompactSpace Bool :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact63 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact64 : PerfectlyNormalSpace Bool :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact65 : CompletelyNormalSpace Bool :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact66 : ¬(Subsingleton Bool) :=
  have h130 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h130
  (by
    let X := Bool
    let h_nontrivial := h130
    exact (not_subsingleton X))
theorem fact67 : ¬(PreconnectedSpace Bool) :=
  propLogic3 _ _ _ fact58 fact66 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact68 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact69 : ¬(ContractibleSpace Bool) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Bool)))
theorem fact70 : Countable Bool :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact71 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact72 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact73 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact74 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact75 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact76 : ¬(TopologyByExample.FixedPointProperty Bool) :=
  propLogic10 _ _ _ fact55 fact66 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Bool)))
theorem fact77 : TopologyByExample.HasCountableDispersionSet Bool :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Bool)))
theorem fact78 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact79 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic72 _ _ _ fact78 fact55 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact80 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact81 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h157 : (DiscreteTopology Bool) → (Countable Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1 h2
      let : DiscreteTopology Bool := h1
      let : Countable Bool := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h156 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic37 (Countable Bool) (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact58 fact70 h157
    exact h156
theorem fact82 : LocallyCompactSpace Bool :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact83 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact84 : ¬(TopologyByExample.NowhereLocallyCompactSpace Bool) :=
  propLogic65 _ _ fact79 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Bool)))
theorem fact85 : TotallyDisconnectedSpace Bool :=
  propLogic16 _ _ _ _ fact62 fact72 fact71 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact86 : TopologyByExample.PunctiformSpace Bool :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Bool)))
theorem fact87 : RegularSpace Bool :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact88 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic10 _ _ _ fact80 fact66 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Bool)))
theorem fact89 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact90 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact91 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact92 : T0Space Bool :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact93 : T2Space Bool :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact94 : T1Space Bool :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact95 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact96 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact97 : TotallySeparatedSpace Bool :=
  propLogic18 _ _ _ fact96 fact92 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)))
theorem fact98 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic19 _ _ _ _ fact89 fact65 fact73 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact99 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact100 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact101 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic13 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact102 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact104 : BaireSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
theorem fact105 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact106 : CompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact100 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact107 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact99 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
theorem fact108 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
theorem fact109 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
theorem fact110 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact111 : PreconnectedSpace unitInterval :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact112 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact111 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact113 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact114 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact115 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact116 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact117 : SecondCountableTopology unitInterval :=
  propLogic21 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact118 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic1 _ _ fact117 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact119 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact120 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic71 _ _ _ _ fact118 fact109 fact119 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
theorem fact121 : RegularSpace unitInterval :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact122 : RegularSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact121 («conditional_rule.countable-power-regular» (X := (unitInterval)))
theorem fact123 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic69 _ _ _ _ fact118 fact122 fact120 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
theorem fact124 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact123 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact125 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
theorem fact126 : ¬(Subsingleton unitInterval) :=
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (unitInterval)))
theorem fact127 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic7 _ _ fact126 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact129 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact130 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact131 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic8 _ _ _ fact130 fact127 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact132 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact133 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact100 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
theorem fact134 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic13 _ _ _ fact122 fact133 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
theorem fact135 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact136 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact137 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact138 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic102 _ _ _ fact137 fact111 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact139 : T2Space unitInterval :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact140 : T2Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact139 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact141 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic12 _ _ fact100 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact142 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic62 _ _ _ _ _ fact140 fact104 fact141 fact113 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
theorem fact143 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact144 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact145 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact144 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact147 : ¬(DiscreteTopology unitInterval) :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic25 _ _ _ fact136 fact147 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact148 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact150 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
theorem fact151 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact152 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact126 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact153 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact154 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic1 _ _ fact153 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact155 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact156 : T1Space unitInterval :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact157 : T1Space (ℕ → unitInterval) :=
  propLogic1 _ _ fact156 («conditional_rule.countable-power-t1» (X := (unitInterval)))
theorem fact158 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact159 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic5 _ _ fact158 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact160 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact159 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact161 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic5 _ _ fact159 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact162 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact161 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact163 : T0Space unitInterval :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact164 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic36 _ _ _ fact163 fact161 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact165 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic4 _ _ fact164 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact166 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact167 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact103 fact166 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact168 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact169 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact170 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact171 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h301 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h302 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic40 _ _ _ fact170 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact172 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact173 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact174 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact112 fact173 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact175 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h309 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h310 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic47 _ _ _ fact120 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact176 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h313 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h314 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic47 _ _ _ fact124 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact177 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h317 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic44 _ _ fact127 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact178 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h320 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h321 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic47 _ _ _ fact123 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact179 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact180 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic41 _ _ _ fact179 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact181 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic45 _ _ _ fact131 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact182 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact183 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h328 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h329 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic41 _ _ _ fact182 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact184 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact185 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact186 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact187 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact138 fact186 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact188 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact189 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic46 _ _ _ fact142 fact188 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact190 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact145 fact172 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact191 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h342 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h343 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic47 _ _ _ fact150 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact192 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h346 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h347 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic47 _ _ _ fact151 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact193 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h350 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h351 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic45 _ _ _ fact152 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact194 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact195 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact196 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact197 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic37 _ _ _ fact194 fact196 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact198 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic21 _ _ _ fact194 fact197 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact199 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact118 fact198 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact200 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact154 fact197 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact201 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact141 fact195 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact202 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
theorem fact203 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact204 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact205 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact157 fact204 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact206 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic39 _ _ _ fact140 fact203 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact207 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h378 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h379 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic45 _ _ _ fact160 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact208 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h382 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h383 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic45 _ _ _ fact149 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact209 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h386 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h387 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic45 _ _ _ fact162 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact210 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h390 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h391 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic47 _ _ _ fact119 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact211 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h394 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h395 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic45 _ _ _ fact165 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
theorem fact212 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact213 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact214 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact215 : BaireSpace ℝ :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact216 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact217 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact218 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact219 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h402 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h401 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact218 h402
    exact h401
theorem fact220 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact221 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact222 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact223 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact224 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact225 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact226 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact227 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact228 : ¬(Subsingleton ℝ) :=
  have _h413 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact227 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact229 : ¬(DiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact223 fact228 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact230 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact231 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact232 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact233 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact232 fact229 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact234 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact217 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact235 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact236 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact235 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact237 : LindelofSpace ℝ :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact238 : LocallyCompactSpace ℝ :=
  propLogic34 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact239 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact240 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact241 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact214 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact242 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact243 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact244 : RegularSpace ℝ :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact245 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic38 _ _ _ fact224 fact243 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact246 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact213 fact228 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact247 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic37 _ _ _ fact241 fact237 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact248 : SecondCountableTopology ℝ :=
  propLogic21 _ _ _ fact241 fact247 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact249 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h448 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h447 : T2Space ℝ := propLogic2 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact218 h448
    exact h447
theorem fact250 : T1Space ℝ :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact251 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact252 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic36 _ _ _ fact222 fact228 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact253 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact251 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact254 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic19 _ _ _ _ fact248 fact219 fact225 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact255 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic31 _ _ _ fact223 fact234 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact256 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact217 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic77 _ _ fact214 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact258 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic77 _ _ fact241 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
theorem fact259 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact258 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
theorem fact260 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
theorem fact261 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact262 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic77 _ _ fact248 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact263 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact264 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic71 _ _ _ _ fact262 fact260 fact263 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
theorem fact265 : RegularSpace (ℕ → ℝ) :=
  propLogic77 _ _ fact244 («conditional_rule.countable-power-regular» (X := (ℝ)))
theorem fact266 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic69 _ _ _ _ fact262 fact265 fact264 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
theorem fact267 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact266 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact268 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic7 _ _ fact228 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact269 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact270 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact271 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact272 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic101 _ _ fact271 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact273 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact274 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic59 _ _ fact217 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
theorem fact275 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
theorem fact276 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic104 _ _ _ fact240 fact223 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact277 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact252 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact278 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact277 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact279 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic5 _ _ fact268 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → ℝ)))
theorem fact280 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic10 _ _ _ fact273 fact279 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (ℕ → ℝ)))
theorem fact281 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact228 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact282 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic77 _ _ fact247 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact283 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic59 _ _ fact217 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact284 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact251 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact285 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact253 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact286 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic103 _ _ fact255 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact287 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact289 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact290 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact291 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact292 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact293 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact294 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact295 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact296 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact297 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h522 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h521 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact295 fact296 h522
  exact h521
theorem fact298 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic29 _ _ _ _ fact287 fact294 fact297 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact299 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact300 : T1Space TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact301 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact295 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact302 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic27 _ _ _ fact300 fact297 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact303 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.RigidDendrite)))
theorem fact304 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic48 _ _ _ _ _ fact299 fact300 fact301 fact303 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
theorem fact305 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact306 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact307 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact308 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic20 _ _ _ _ _ fact305 fact306 fact300 fact307 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact309 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact310 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic22 _ _ _ _ fact309 fact295 fact306 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact311 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic97 _ _ _ _ fact295 fact300 fact296 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact312 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact313 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact314 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic13 _ _ _ fact306 fact313 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact315 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact316 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic34 _ _ _ fact288 fact315 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact317 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic105 _ _ _ _ _ fact305 fact306 fact300 fact311 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact318 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic8 _ _ _ fact295 fact298 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact319 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic106 _ _ _ _ fact294 fact313 fact311 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact320 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ fact316 fact312 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact321 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact322 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic19 _ _ _ _ fact295 fact291 fact310 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact323 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic40 _ _ _ fact2 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact59 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact325 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ fact324 fact4 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact326 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h573 : Nonempty (ℕ → Bool) := inferInstance
  have h575 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h575
  have _h574 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h575
    exact (inferInstance))
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact327 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h579 : Nonempty (ℕ → Bool) := inferInstance
  have h581 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h581
  have _h580 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h581
    exact (inferInstance))
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact328 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact327 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact329 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact62 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact330 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact96 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact331 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact89 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact332 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact94 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact333 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact334 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact66 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact335 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic8 _ _ _ fact333 fact334 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact336 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h600 : Nonempty (ℕ → Bool) := inferInstance
  propLogic9 _ _ _ _ _ _ fact329 fact330 fact331 fact332 fact335 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact337 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact338 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic39 _ _ _ fact336 fact337 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact339 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic45 _ _ _ fact334 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact340 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ fact326 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact341 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact342 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic72 _ _ _ fact37 fact341 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact343 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic98 _ _ _ fact342 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact344 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact87 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact345 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact62 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact346 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact344 fact345 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact347 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact348 : LocallyCompactSpace ℕ :=
  propLogic18 _ _ _ fact347 fact34 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact349 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ fact346 fact348 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact350 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact67 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact351 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic45 _ _ _ fact350 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact352 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact93 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact353 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact354 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic12 _ _ fact62 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact355 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact356 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ _ _ fact352 fact353 fact354 fact355 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact357 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic45 _ _ _ fact356 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact358 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ fact331 fact24 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact359 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact90 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact360 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ fact359 fact17 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact361 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact362 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ fact354 fact361 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact363 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ fact332 fact30 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact364 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic1 _ _ fact85 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact365 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ fact364 fact40 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact366 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact2 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact367 : CompactSpace (OnePoint (ℕ)) :=
  propLogic74 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact368 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact369 : T2Space (OnePoint (ℕ)) :=
  propLogic75 _ _ _ fact29 fact368 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact370 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
theorem fact371 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic76 _ _ _ _ fact29 fact368 fact370 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
theorem fact372 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ fact37 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact373 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic78 _ _ _ _ _ fact367 fact369 fact371 fact372 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
theorem fact374 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact375 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic77 _ _ fact374 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
theorem fact376 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic37 _ _ _ fact373 fact375 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
theorem fact377 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact378 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ _ fact376 fact377 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact379 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact378 fact4 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact380 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact381 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic79 _ _ fact380 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact382 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact381 fact380 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact383 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact384 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ _ fact29 fact368 fact383 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact385 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact384 fact383 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact386 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic67 _ _ fact2 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact387 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic53 _ _ _ fact386 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact388 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact389 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic80 _ _ _ _ fact29 fact368 fact388 («conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact390 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact389 fact388 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact391 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact392 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic82 _ _ _ _ _ _ _ _ fact391 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact393 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact392 fact391 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact394 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic108 _ _ _ fact342 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact395 : RegularSpace (OnePoint (ℕ)) :=
  propLogic85 _ _ _ _ fact29 fact368 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact396 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ _ fact395 fact377 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact397 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact396 fact348 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact398 : T1Space (OnePoint (ℕ)) :=
  propLogic77 _ _ fact30 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact399 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic34 _ _ _ fact372 fact398 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact400 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic73 _ _ _ fact399 fact386 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact401 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic53 _ _ _ fact400 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact402 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic65 _ _ fact342 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact403 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic55 _ _ _ fact402 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact404 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact405 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact404 fact47 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact406 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact372 fact37 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact407 : Countable (OnePoint (ℕ)) :=
  propLogic77 _ _ fact16 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact408 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h743 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h742 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic81 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact16 fact0 h743
    exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact409 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h744 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h741 : FirstCountableTopology (OnePoint (ℕ)) := propLogic18 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact408 fact375 h744
    exact h741
theorem fact410 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic34 _ _ _ fact407 fact409 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact411 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact410 fact24 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact412 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic77 _ _ fact17 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact413 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact412 fact17 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact414 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact415 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact414 fact361 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact416 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact399 fact40 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact417 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic34 _ _ _ fact407 fact398 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact418 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact417 fact52 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact419 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h766 : (DiscreteTopology ℕ) → (Countable ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1 h2
      let : DiscreteTopology ℕ := h1
      let : Countable ℕ := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h765 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic37 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact0 fact16 h766
    exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact420 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h767 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h764 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact419 h767
    exact h764
theorem fact421 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic19 _ _ _ _ fact24 fact420 fact380 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact422 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic87 _ _ _ _ fact29 fact368 fact421 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact423 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic52 _ _ _ fact422 fact421 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
