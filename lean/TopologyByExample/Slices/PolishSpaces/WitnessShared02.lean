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
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SineCurves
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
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
Generated shared base-space witness facts (shard 02).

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
theorem fact0 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact1 : TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact2 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
theorem fact3 : ¬(CompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic14 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact5 : PreconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact6 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact7 : RegularSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact8 : ¬(IndiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic7 _ _ fact3 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact9 : ¬(PreirreducibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic37 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact10 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic11 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact11 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic38 _ _ _ _ fact0 fact9 fact10 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CompleteErdosInfinity)) (h3 := h3))
theorem fact12 : ¬(ContractibleSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic14 _ _ fact11 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact13 : SecondCountableTopology TopologyByExample.CompleteErdosInfinity := inferInstance
theorem fact14 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic28 _ _ _ fact13 fact2 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact15 : ¬(DiscreteTopology TopologyByExample.CompleteErdosInfinity) :=
  propLogic14 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact16 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
theorem fact17 : T2Space TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact18 : T1Space TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact19 : ¬(Subsingleton TopologyByExample.CompleteErdosInfinity) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact20 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdosInfinity) :=
  propLogic15 _ _ _ _ fact5 fact18 fact19 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact21 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic39 _ _ _ _ fact0 fact18 fact19 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact22 : LindelofSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact23 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic17 _ _ _ fact22 fact2 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact24 : ¬(LocallyCompactSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic14 _ _ fact23 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic40 _ _ _ _ fact18 fact1 fact9 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact26 : TopologyByExample.PunctiformSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic41 _ _ _ fact17 fact1 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact27 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic42 _ _ _ _ _ fact5 fact17 fact26 fact19 (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.CompleteErdosInfinity)) (h4 := h4))
theorem fact28 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) := TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
theorem fact29 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact30 : ¬(TotallyDisconnectedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic17 _ _ _ fact5 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact31 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdosInfinity :=
  propLogic22 _ _ _ fact1 fact17 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact32 : ¬(TotallySeparatedSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic7 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdosInfinity) :=
  propLogic17 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompleteErdosInfinity)))
theorem fact34 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact35 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact36 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact37 : ¬(Finite ℕ) :=
  have h62 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h62
  (by
    let X := ℕ
    let h_infinite := h62
    exact (Infinite.not_finite))
theorem fact38 : ¬(CompactSpace ℕ) :=
  propLogic28 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact39 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact40 : Countable ℕ :=
  have h69 : Countable ℕ := inferInstance
  let : Countable ℕ := h69
  (by
    let X := ℕ
    let h_countable := h69
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact41 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h70 : (DiscreteTopology ℕ) → (Countable ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * - 
      let X : Type _ := ℕ
      intro h1 h2
      let : DiscreteTopology ℕ := h1
      let : Countable ℕ := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h67 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic31 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact36 fact40 h70
    exact h67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact42 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h71 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * - 
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h66 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact41 h71
    exact h66
theorem fact43 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact44 : ¬(PreconnectedSpace ℕ) :=
  propLogic28 _ _ _ fact36 fact43 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact45 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact44 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact46 : ¬(ContractibleSpace ℕ) :=
  propLogic14 _ _ fact45 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact47 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact48 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact49 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact50 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact51 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact52 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact53 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact54 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic11 _ _ _ fact50 fact38 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact55 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact56 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact57 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic43 _ _ _ fact56 fact34 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact58 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact59 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
theorem fact60 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact61 : LindelofSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact62 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact63 : LocallyCompactSpace ℕ :=
  propLogic41 _ _ _ fact62 fact50 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact64 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic23 _ _ fact57 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact65 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact66 : T0Space ℕ :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact67 : TotallySeparatedSpace ℕ :=
  propLogic41 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact68 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact69 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact70 : RegularSpace ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact71 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic8 _ _ _ fact60 fact43 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (ℕ)))
theorem fact72 : SecondCountableTopology ℕ :=
  propLogic4 _ _ _ fact58 fact47 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
theorem fact73 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact74 : T2Space ℕ :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact75 : T1Space ℕ :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact76 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic22 _ _ _ fact40 fact75 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact77 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic12 _ _ _ _ fact72 fact42 fact51 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact78 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact79 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
theorem fact80 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
theorem fact81 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact82 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
theorem fact83 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact84 : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact85 : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
theorem fact86 : CountablyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact87 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
theorem fact88 : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact89 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
theorem fact90 : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact91 : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact92 : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact93 : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h160 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact94 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic15 _ _ _ _ fact84 fact92 fact93 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact95 : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact96 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact95 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact97 : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact98 : LindelofSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact99 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h172 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h171 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogic37 (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) fact83 fact95 h172
  exact h171
theorem fact100 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic29 _ _ _ _ _ fact91 fact81 fact97 fact93 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact101 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic20 _ _ _ fact83 fact93 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact102 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact103 : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
theorem fact104 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic8 _ _ _ fact79 fact93 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact105 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact106 : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic4 _ _ _ fact86 fact105 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact107 : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic31 _ _ _ fact90 fact98 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact108 : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact109 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact110 : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic17 _ _ _ fact84 fact96 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
theorem fact111 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact112 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact113 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact114 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact115 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact116 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact117 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact118 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact119 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact120 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact121 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h203 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h202 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact119 fact120 h203
  exact h202
theorem fact122 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ _ _ fact111 fact118 fact121 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact123 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact124 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact125 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact126 : ¬(Finite TopologyByExample.RigidDendrite) :=
  propLogic37 _ _ _ fact124 fact121 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact127 : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.RigidDendrite)))
theorem fact128 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic35 _ _ _ _ _ fact123 fact124 fact125 fact127 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
theorem fact129 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact130 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact131 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact132 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic3 _ _ _ _ _ fact129 fact130 fact124 fact131 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact133 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact134 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic5 _ _ _ _ fact133 fact119 fact130 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact135 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic34 _ _ _ _ fact119 fact124 fact120 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact136 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic14 _ _ fact135 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact137 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact138 : LocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic1 _ _ _ fact130 fact137 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact139 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact140 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic22 _ _ _ fact112 fact139 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact141 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ _ _ _ fact129 fact130 fact124 fact135 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact142 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic9 _ _ _ fact119 fact122 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact143 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic45 _ _ _ _ fact118 fact137 fact135 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic11 _ _ _ fact140 fact136 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact145 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact146 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic12 _ _ _ _ fact119 fact115 fact134 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact147 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact148 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact149 : CountablyCompactSpace unitInterval :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact150 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact151 : RegularSpace unitInterval :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact152 : BaireSpace unitInterval :=
  propLogic1 _ _ _ fact149 fact151 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
theorem fact153 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact154 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact150 fact153 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact155 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact156 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h258 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h257 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact155 h258
    exact h257
theorem fact157 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact158 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact159 : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem fact160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact161 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact162 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact163 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact164 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact160 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact165 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
theorem fact166 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact167 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact168 : T2Space unitInterval :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact169 : T1Space unitInterval :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact170 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (unitInterval)))
theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic15 _ _ _ _ fact158 fact169 fact170 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact172 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact173 : LocallyCompactSpace unitInterval :=
  propLogic1 _ _ _ fact151 fact153 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact174 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact175 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (unitInterval)))
theorem fact176 : SigmaCompactSpace unitInterval :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact177 : ¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval) :=
  propLogic16 _ _ _ _ _ fact168 fact152 fact176 fact159 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (unitInterval)))
theorem fact178 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact179 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact180 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic30 _ _ _ fact161 fact179 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (unitInterval)) (h2 := h2))
theorem fact181 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic10 _ _ _ fact172 fact164 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem fact182 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
theorem fact183 : SecondCountableTopology unitInterval :=
  propLogic4 _ _ _ fact149 fact182 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
theorem fact184 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
theorem fact185 : T0Space unitInterval :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact186 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact187 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic11 _ _ _ fact174 fact164 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact188 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact186 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact189 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic12 _ _ _ _ fact183 fact156 fact162 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact190 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic20 _ _ _ fact185 fact188 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
