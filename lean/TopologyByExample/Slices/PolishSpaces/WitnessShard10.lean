/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
import TopologyByExample.Slices.PolishSpaces.WitnessShared02
import TopologyByExample.Slices.PolishSpaces.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.Plane
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 10 for explicit study spaces.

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev sp0 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp1 := (ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp3 := (TopologyByExample.RigidDendrite) ⊕ (Unit)
private noncomputable abbrev sp4 := (ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)
private theorem fact0 : ¬(PreconnectedSpace (sp4)) :=
  have h3 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3
  have h4 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4
  have _h2 : Nonempty (ℝ × ℝ) := inferInstance
  have _h5 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h9 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h9
  have h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h10
  have _h8 : Nonempty (ℝ × ℝ) := inferInstance
  have _h11 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact63 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic55 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h23 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h24 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact114 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic55 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h29 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h30 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact113 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic55 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact11 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h35 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h36 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact115 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic55 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact13 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h41 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h42 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact117 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem fact14 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic55 _ _ _ fact13 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h47 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h48 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic152 _ _ Shared00.fact108 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic55 _ _ _ fact15 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact17 : ¬(DiscreteTopology (sp4)) :=
  propLogic48 _ _ _ Shared02.fact59 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact18 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h55 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h56 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic157 _ _ Shared00.fact105 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact19 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic55 _ _ _ fact18 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact20 : ¬(ContractibleSpace (sp4)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact21 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact22 : ¬(CompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact50 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact23 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact49 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact24 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic24 _ _ fact23 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact25 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact97 Shared00.fact97 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact26 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ fact25 Shared02.fact69 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact27 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic48 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact28 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic80 _ _ _ Shared02.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact29 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact102 Shared00.fact102 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h81 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h81
  have h82 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h82
  have _h80 : Nonempty (ℝ × ℝ) := inferInstance
  have _h83 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic153 _ _ _ fact29 Shared02.fact63 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic24 _ _ fact30 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact32 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact110 Shared00.fact110 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact33 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ fact32 Shared02.fact67 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact34 : T2Space (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact111 Shared00.fact111 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact35 : T2Space (sp4) :=
  propLogic79 _ _ _ fact34 Shared02.fact71 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact36 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact83 Shared00.fact83 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact37 : BaireSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ × ℝ)))
private theorem fact38 : BaireSpace (sp4) :=
  propLogic79 _ _ _ fact37 Shared02.fact48 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact39 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic115 _ _ _ _ _ _ fact26 fact33 fact35 fact38 fact24 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact40 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic24 _ _ fact31 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact41 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic49 _ _ _ Shared02.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact42 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
private theorem fact43 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic55 _ _ _ fact42 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h110 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h107 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact33 fact43 h110
  exact h107
private theorem fact45 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
private theorem fact46 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic55 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact47 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
private theorem fact48 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact47 Shared02.fact60 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact49 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact89 Shared00.fact89 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
private theorem fact50 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact49 Shared02.fact56 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact51 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact103 Shared00.fact103 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact52 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
private theorem fact53 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
private theorem fact54 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic12 _ _ _ _ fact32 fact53 fact49 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
private theorem fact55 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ fact54 Shared02.fact74 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ fact36 Shared02.fact52 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact57 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic151 _ _ Shared00.fact109 Shared00.fact109 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact58 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ fact57 Shared02.fact68 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.MetricFan)))
private theorem fact59 : ¬(PreconnectedSpace (sp0)) :=
  have h137 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h137
  have h138 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h138
  have _h136 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h139 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact60 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h143 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h143
  have h144 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h144
  have _h142 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h145 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact61 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic43 _ _ _ Shared02.fact63 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact62 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic24 _ _ fact59 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact63 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact64 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact65 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact66 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact67 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact68 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact66 fact67 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact69 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h166 : Nonempty (ℕ → Bool) := inferInstance
  have _h167 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic46 _ _ _ _ _ _ _ _ _ _ _ _ _ fact64 fact65 fact68 Shared02.fact35 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ fact69 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact71 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact72 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h173 : Nonempty (ℕ → Bool) := inferInstance
  have _h174 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact40 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact72 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact74 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h179 : Nonempty (ℕ → Bool) := inferInstance
  have _h180 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact35 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact75 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact74 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact76 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h185 : Nonempty (ℕ → Bool) := inferInstance
  have _h186 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact41 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ fact76 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact78 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h191 : Nonempty (ℕ → Bool) := inferInstance
  have _h192 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact43 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact78 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact80 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h199 : Nonempty (ℕ → Bool) := inferInstance
  have _h200 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic55 _ _ _ fact80 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ fact81 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact83 : ¬(DiscreteTopology (sp0)) :=
  propLogic43 _ _ _ Shared02.fact59 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact84 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h207 : Nonempty (ℕ → Bool) := inferInstance
  have _h208 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact36 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ fact84 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact86 : ¬(ContractibleSpace (sp0)) :=
  propLogic24 _ _ fact60 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact87 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact88 : ¬(CompactSpace (sp0)) :=
  propLogic43 _ _ _ Shared02.fact50 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact89 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ Shared02.fact49 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact90 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact89 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact91 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact92 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic14 _ _ _ fact91 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact93 : SigmaCompactSpace (sp0) :=
  propLogic64 _ _ _ fact92 Shared02.fact69 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact94 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact95 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic68 _ _ _ Shared02.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h233 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h233
  have h234 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h234
  have _h232 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h235 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic59 _ _ _ _ _ fact74 Shared02.fact73 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact98 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact99 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic14 _ _ _ fact98 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : SecondCountableTopology (sp0) :=
  propLogic64 _ _ _ fact99 Shared02.fact67 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact101 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact102 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic14 _ _ _ fact101 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : T2Space (sp0) :=
  propLogic64 _ _ _ fact102 Shared02.fact71 («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic14 _ _ _ fact63 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : BaireSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact106 : BaireSpace (sp0) :=
  propLogic64 _ _ _ fact105 Shared02.fact48 («conditional_rule.sum-baire» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ _ _ fact93 fact100 fact103 fact106 fact90 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact97 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact109 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic63 _ _ _ Shared02.fact66 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact110 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h266 : Nonempty (ℕ → Bool) := inferInstance
  have _h267 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ fact110 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h270 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h263 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact100 fact111 h270
  exact h263
private theorem fact113 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact114 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact115 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic65 _ _ _ _ _ _ _ _ fact113 fact114 Shared02.fact1 Shared02.fact21 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact116 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic64 _ _ _ fact115 Shared02.fact58 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact117 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic66 _ _ _ _ _ _ _ _ fact113 fact114 Shared02.fact1 Shared02.fact22 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact118 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact117 Shared02.fact60 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact119 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact120 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact121 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic14 _ _ _ fact120 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact122 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact121 Shared02.fact56 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact123 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact46 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact124 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact125 : PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic67 _ _ _ _ _ _ _ _ fact113 fact101 fact124 Shared02.fact1 Shared02.fact18 Shared02.fact8 fact98 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact126 : CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact127 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic12 _ _ _ _ fact99 fact126 fact121 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
private theorem fact128 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact127 Shared02.fact74 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact129 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic64 _ _ _ fact104 Shared02.fact52 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact130 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact131 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic14 _ _ _ fact130 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact132 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic64 _ _ _ fact131 Shared02.fact68 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact133 : ¬(PreconnectedSpace (sp1)) :=
  have _h310 : Nonempty (ℕ → Bool) := inferInstance
  have _h311 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact134 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h314 : Nonempty (ℕ → Bool) := inferInstance
  have _h315 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact135 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact136 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic55 _ _ _ fact135 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact137 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact133 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact138 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
private theorem fact139 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact140 : T1Space (sp1) :=
  propLogic79 _ _ _ fact65 fact139 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact141 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
private theorem fact142 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact143 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
private theorem fact144 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h333 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic21 _ _ _ fact142 fact144 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact147 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic23 _ _ _ fact140 fact146 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact148 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ fact145 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact149 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ fact148 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact150 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact151 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic48 _ _ _ fact150 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact152 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
private theorem fact153 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
private theorem fact154 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic34 _ _ _ _ fact152 fact139 fact153 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact155 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ fact154 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact156 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic55 _ _ _ fact80 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact157 : ¬(DiscreteTopology (sp1)) :=
  propLogic55 _ _ _ fact67 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact158 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ fact145 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact159 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic48 _ _ _ fact158 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact160 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact161 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
private theorem fact162 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic79 _ _ _ fact160 fact161 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact163 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact134 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact164 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact165 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
private theorem fact166 : ¬(CompactSpace (sp1)) :=
  propLogic48 _ _ _ fact165 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact167 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact168 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
private theorem fact169 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact170 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact171 : RegularSpace (sp1) :=
  propLogic79 _ _ _ fact167 fact170 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact172 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact173 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
private theorem fact174 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact175 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic79 _ _ _ fact172 fact174 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact176 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact171 fact175 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact177 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact178 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ _ fact177 fact174 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact179 : SigmaCompactSpace (sp1) :=
  propLogic79 _ _ _ fact91 fact178 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact180 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact181 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact101 fact64 fact91 fact180 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact182 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic55 _ _ _ fact181 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact183 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact184 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic31 _ _ _ _ fact183 fact139 fact144 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact185 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic54 _ _ _ fact68 fact184 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact186 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact187 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h403 : Nonempty (ℕ → Bool) := inferInstance
  have _h404 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ fact186 fact183 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact188 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact187 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact189 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact190 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
private theorem fact191 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic38 _ _ _ _ _ fact190 fact139 fact189 fact144 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact192 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h413 : Nonempty (ℕ → Bool) := inferInstance
  have _h414 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ fact130 fact189 fact186 fact183 fact191 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact193 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact188 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact194 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact113 fact114 fact98 fact65 fact68 fact67 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact195 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic82 _ _ _ fact194 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact196 : SecondCountableTopology (sp1) :=
  propLogic79 _ _ _ fact98 fact152 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact197 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic48 _ _ _ fact153 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h427 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h422 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact196 fact197 h427
  exact h422
private theorem fact199 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact200 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ _ _ _ fact178 fact170 fact139 fact161 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact201 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic79 _ _ _ fact199 fact200 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact202 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact203 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact204 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ fact202 fact203 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact205 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ _ _ fact203 fact152 fact170 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact206 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic79 _ _ _ fact120 fact205 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact207 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h447 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h446 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact207 h447
    exact h446
private theorem fact209 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact98 fact208 fact120 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact210 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact211 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact212 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic12 _ _ _ _ fact152 fact211 fact205 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact213 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ fact209 fact212 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact214 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic79 _ _ _ fact63 fact168 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact215 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic79 _ _ _ fact130 fact189 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact216 : ¬(PreconnectedSpace (sp2)) :=
  have _h461 : Nonempty Unit := inferInstance
  have _h462 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact217 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h465 : Nonempty Unit := inferInstance
  have _h466 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact218 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
private theorem fact219 : LocallyConnectedSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact65 fact218 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact220 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic24 _ _ fact216 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact221 : T1Space (sp2) :=
  propLogic79 _ _ _ Shared00.fact75 fact139 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact222 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact145 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact223 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic23 _ _ _ fact221 fact222 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact224 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact148 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact225 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic48 _ _ _ fact150 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact154 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic158 _ _ _ _ fact139 fact190 fact144 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic48 _ _ _ fact227 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact229 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ fact154 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact230 : ¬(DiscreteTopology (sp2)) :=
  propLogic48 _ _ _ fact229 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact231 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic48 _ _ _ fact158 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact232 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic79 _ _ _ Shared00.fact62 fact161 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact233 : ¬(ContractibleSpace (sp2)) :=
  propLogic24 _ _ fact217 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact234 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact216 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact235 : ¬(CompactSpace (sp2)) :=
  propLogic48 _ _ _ fact165 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact236 : RegularSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact70 fact170 («conditional_rule.sum-regular» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact237 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact78 fact174 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact238 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact239 : SigmaCompactSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact73 fact178 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact240 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared00.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact241 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic116 _ _ _ Shared00.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact242 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h515 : Nonempty Unit := inferInstance
  have _h516 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact76 fact183 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact243 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact242 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact244 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h521 : Nonempty Unit := inferInstance
  have _h522 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact72 fact189 Shared00.fact76 fact183 fact191 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact245 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact243 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact246 : TopologyByExample.RigidSpace (sp2) :=
  have _h527 : Nonempty Unit := inferInstance
  have _h528 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic159 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact76 fact183 Shared00.fact68 fact190 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact247 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ Shared00.fact71 fact152 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact248 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic48 _ _ _ fact153 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h535 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h530 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact247 fact248 h535
  exact h530
private theorem fact250 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact59 fact200 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact251 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact61 fact203 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact252 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact58 fact205 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact253 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact77 fact212 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact254 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact53 fact168 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact255 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ Shared00.fact72 fact189 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact256 : ¬(PreconnectedSpace (sp3)) :=
  have _h549 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h550 : Nonempty Unit := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact257 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h553 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h554 : Nonempty Unit := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact258 : LocallyConnectedSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact135 Shared00.fact65 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact259 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic24 _ _ fact256 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact260 : T1Space (sp3) :=
  propLogic64 _ _ _ Shared02.fact118 Shared00.fact75 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact261 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic47 _ _ _ Shared02.fact141 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact262 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic23 _ _ _ fact260 fact261 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact263 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic47 _ _ _ Shared02.fact140 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact264 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic47 _ _ _ Shared02.fact142 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact265 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ Shared02.fact129 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact266 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic47 _ _ _ Shared02.fact139 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact267 : ¬(DiscreteTopology (sp3)) :=
  propLogic47 _ _ _ Shared02.fact130 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact268 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic47 _ _ _ Shared02.fact138 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact269 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic64 _ _ _ Shared02.fact125 Shared00.fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact270 : ¬(ContractibleSpace (sp3)) :=
  propLogic24 _ _ fact257 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact271 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact256 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact272 : CompactSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact105 Shared00.fact50 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact273 : RegularSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact124 Shared00.fact70 («conditional_rule.sum-regular» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact274 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact133 Shared00.fact78 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact275 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact276 : SigmaCompactSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact123 Shared00.fact73 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact277 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic43 _ _ _ Shared00.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact278 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic68 _ _ _ Shared00.fact63 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact279 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h599 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h600 : Nonempty Unit := inferInstance
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact110 Shared00.fact76 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact280 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic24 _ _ fact279 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact281 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h605 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h606 : Nonempty Unit := inferInstance
  propLogic160 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact119 Shared00.fact72 Shared02.fact110 Shared00.fact76 Shared02.fact122 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact282 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic24 _ _ fact280 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact283 : TopologyByExample.RigidSpace (sp3) :=
  have _h611 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h612 : Nonempty Unit := inferInstance
  propLogic161 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact110 Shared00.fact76 Shared02.fact117 Shared00.fact68 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact284 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ Shared02.fact105 Shared00.fact50 Shared02.fact115 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact285 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic47 _ _ _ Shared02.fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact286 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact126 Shared00.fact59 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact287 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact127 Shared00.fact61 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact288 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact128 Shared00.fact58 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact289 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact143 Shared00.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact290 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact103 Shared00.fact53 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact291 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic64 _ _ _ Shared02.fact119 Shared00.fact72 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact292 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic128 _ _ _ _ fact174 fact138 fact144 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact293 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact292 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact294 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact168 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact295 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ _ _ _ fact138 fact294 fact178 fact141 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact296 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic28 _ _ _ fact190 fact144 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact297 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ fact296 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact298 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ fact297 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h645 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * - 
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h644 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact152 fact153 h645
  exact h644
private theorem fact300 : PreconnectedSpace Unit :=
  propLogic2 _ _ Shared00.fact48 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact301 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact302 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact303 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic2 _ _ Shared00.fact51 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem fact304 : TopologyByExample.HasDispersionPoint Unit :=
  have _h653 : Nonempty Unit := inferInstance
  propLogic2 _ _ Shared00.fact51 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact305 : ZeroDimensionalSpace Unit :=
  propLogic0 _ _ Shared00.fact52 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact306 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared00.fact52 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact307 : T0Space Unit :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Unit)))
private theorem fact308 : TotallySeparatedSpace Unit :=
  propLogic26 _ _ _ fact305 fact307 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem fact309 : LocallyCompactSpace Unit :=
  propLogic18 _ _ _ fact300 Shared00.fact49 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h666 : (PreconnectedSpace Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Unit
      intro h1 h2
      let : PreconnectedSpace Unit := h1
      let : TopologyByExample.EmbeddableInRealLine Unit := h2
      exact («conditional_rule.connected-embeddable-in-real-line-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h665 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic18 (PreconnectedSpace Unit) (TopologyByExample.EmbeddableInRealLine Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) fact300 Shared00.fact49 h666
    exact h665
-- 0000000000000000010100000000111: sum(plane, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan))) := ⟨fact0, fact1, fact2, fact3, fact6, fact8, fact10, fact12, fact14, fact16, fact17, fact19, fact5, fact20, fact21, fact22, fact24, fact26, fact27, fact28, fact30, fact31, fact39, fact40, fact41, fact44, fact43, fact46, fact48, fact50, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  Core.mk_realises 1879703552 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact5) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_true fact26) (dec_false fact27) (dec_true fact28) (dec_false fact30) (dec_false fact31) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact44) (dec_false fact43) (dec_false fact46) (dec_true fact48) (dec_true fact50) (dec_true fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703552 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact56, fact58⟩, realises18⟩
-- 0000000000000000010100000001111: sum(product(cantor-set, comb-space), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) := ⟨fact59, fact60, fact61, fact62, fact71, fact73, fact75, fact77, fact79, fact82, fact83, fact85, fact70, fact86, fact87, fact88, fact90, fact93, fact94, fact95, fact96, fact97, fact107, fact108, fact109, fact112, fact111, fact116, fact118, fact122, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  Core.mk_realises 2013921280 (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact70) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact90) (dec_true fact93) (dec_false fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact112) (dec_false fact111) (dec_true fact116) (dec_true fact118) (dec_true fact122) (dec_true fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact129, fact132⟩, realises19⟩
-- 0000000000001000110000000001111: sum(cantor-set, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact133, fact134, fact136, fact137, fact147, fact146, fact149, fact151, fact155, fact156, fact157, fact159, fact162, fact163, fact164, fact166, fact176, fact179, fact182, fact185, fact187, fact188, fact192, fact193, fact195, fact198, fact197, fact201, fact204, fact206, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  Core.mk_realises 2013466624 (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact137) (dec_false fact147) (dec_false fact146) (dec_false fact149) (dec_false fact151) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact166) (dec_true fact176) (dec_true fact179) (dec_false fact182) (dec_false fact185) (dec_false fact187) (dec_false fact188) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_false fact198) (dec_false fact197) (dec_true fact201) (dec_true fact204) (dec_true fact206) (dec_true fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact214, fact215⟩, realises40⟩
-- 0010000000001000110100001001111: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact216, fact217, fact219, fact220, fact223, fact222, fact224, fact225, fact226, fact228, fact230, fact231, fact232, fact233, fact234, fact235, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact249, fact248, fact250, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  Core.mk_realises 2030768132 (dec_false fact216) (dec_false fact217) (dec_true fact219) (dec_false fact220) (dec_false fact223) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact249) (dec_false fact248) (dec_true fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact254, fact255⟩, realises86⟩
-- 0010000000001001110100001001111: sum(rigid-dendrite, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Unit)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) := ⟨fact256, fact257, fact258, fact259, fact262, fact261, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Unit)) = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  Core.mk_realises 2030800900 (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact262) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact275) (dec_true fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Unit)), inferInstance, ⟨fact290, fact291⟩, realises94⟩
-- 1110000000001100110000001001111: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite) ∧ (ContractibleSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (LocallyCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) := ⟨fact183, fact142, fact218, fact292, fact293, fact145, fact148, fact150, fact154, fact227, fact229, fact158, fact161, fact141, fact143, fact165, fact173, fact178, fact295, fact184, fact296, fact297, fact191, fact298, fact190, fact299, fact153, fact200, fact203, fact205, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  Core.mk_realises 2030252039 (dec_true fact183) (dec_true fact142) (dec_true fact218) (dec_false fact292) (dec_false fact293) (dec_false fact145) (dec_false fact148) (dec_false fact150) (dec_false fact154) (dec_false fact227) (dec_false fact229) (dec_false fact158) (dec_true fact161) (dec_true fact141) (dec_false fact143) (dec_false fact165) (dec_true fact173) (dec_true fact178) (dec_false fact295) (dec_false fact184) (dec_false fact296) (dec_false fact297) (dec_false fact191) (dec_false fact298) (dec_true fact190) (dec_false fact299) (dec_false fact153) (dec_true fact200) (dec_true fact203) (dec_true fact205) (dec_true fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact168, fact189⟩, realises113⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨fact300, fact302, Shared00.fact65, fact303, fact304, Shared00.fact74, Shared00.fact76, fact308, fact305, fact306, Shared00.fact52, Shared00.fact69, Shared00.fact62, fact301, Shared00.fact48, Shared00.fact50, fact309, Shared00.fact73, Shared00.fact67, Shared00.fact63, Shared00.fact64, Shared00.fact47, Shared00.fact57, Shared00.fact46, Shared00.fact68, fact310, Shared00.fact49, Shared00.fact59, Shared00.fact61, Shared00.fact58, Shared00.fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true fact300) (dec_true fact302) (dec_true Shared00.fact65) (dec_true fact303) (dec_true fact304) (dec_true Shared00.fact74) (dec_true Shared00.fact76) (dec_true fact308) (dec_true fact305) (dec_true fact306) (dec_true Shared00.fact52) (dec_true Shared00.fact69) (dec_true Shared00.fact62) (dec_true fact301) (dec_true Shared00.fact48) (dec_true Shared00.fact50) (dec_true fact309) (dec_true Shared00.fact73) (dec_false Shared00.fact67) (dec_true Shared00.fact63) (dec_true Shared00.fact64) (dec_true Shared00.fact47) (dec_true Shared00.fact57) (dec_true Shared00.fact46) (dec_true Shared00.fact68) (dec_true fact310) (dec_true Shared00.fact49) (dec_true Shared00.fact59) (dec_true Shared00.fact61) (dec_true Shared00.fact58) (dec_true Shared00.fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨Shared00.fact53, Shared00.fact72⟩, realises118⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
