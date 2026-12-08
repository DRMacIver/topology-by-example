/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)
private noncomputable abbrev sp1 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)
private noncomputable abbrev sp2 := (ℕ → Bool) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp3 := (ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev sp4 := (TopologyByExample.CombSpace) ⊕ (Bool)
private noncomputable abbrev sp5 := (TopologyByExample.CombSpace) ⊕ (ℕ)
private theorem fact0 : ¬(PreconnectedSpace (sp3)) :=
  have _h2 : Nonempty (ℕ → ℕ) := inferInstance
  have _h3 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h6 : Nonempty (ℕ → ℕ) := inferInstance
  have _h7 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic42 _ _ _ Shared01.fact10 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic55 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic48 _ _ _ Shared03.fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact32 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact33 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact36 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact38 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic55 _ _ _ fact11 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact13 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact14 : ¬(DiscreteTopology (sp3)) :=
  propLogic55 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact29 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact16 : ¬(ContractibleSpace (sp3)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact18 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared01.fact4 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact19 : ¬(CompactSpace (sp3)) :=
  propLogic55 _ _ _ fact18 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact20 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact21 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact22 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic24 _ _ fact21 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact23 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact24 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic55 _ _ _ fact23 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact28 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact26 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic56 _ _ _ _ Shared01.fact4 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact27 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic57 _ _ fact26 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic54 _ _ _ fact27 Shared03.fact18 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact29 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact36 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h66 : Nonempty (ℕ → ℕ) := inferInstance
  have _h67 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic109 _ _ _ _ _ fact29 Shared03.fact33 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact31 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic24 _ _ fact30 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact32 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact13 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic99 _ _ _ _ _ _ _ _ _ _ fact32 Shared03.fact35 fact26 Shared03.fact24 Shared03.fact9 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact34 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic24 _ _ fact31 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact36 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact33 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact37 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic62 _ _ _ _ _ _ fact35 fact32 fact36 fact26 fact13 (fun _ _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact38 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic82 _ _ _ fact37 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact39 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact39 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact40 : SecondCountableTopology (sp3) :=
  propLogic79 _ _ _ fact39 Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact41 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic48 _ _ _ Shared03.fact15 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h92 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h85 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact40 fact41 h92
  exact h85
private theorem fact43 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact12 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact44 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact11 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact45 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact46 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic79 _ _ _ fact45 Shared03.fact10 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact47 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact24 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact48 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact49 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact50 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact39 fact49 fact45 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact51 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic79 _ _ _ fact50 Shared03.fact37 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact52 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ fact35 Shared03.fact0 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact53 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ fact32 Shared03.fact35 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact54 : ¬(PreconnectedSpace (sp1)) :=
  have h117 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h117
  have h118 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h118
  have _h116 : Nonempty (sp2) := inferInstance
  have h120 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h120
  have _h119 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h120
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (sp2)) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h124 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h124
  have h125 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h125
  have _h123 : Nonempty (sp2) := inferInstance
  have h127 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h127
  have _h126 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h127
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (sp2)) (Y := (ℕ)))
private theorem fact56 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact57 : ¬(LocallyConnectedSpace (sp2)) :=
  have _h133 : Nonempty (ℕ → Bool) := inferInstance
  have _h134 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic55 _ _ _ fact56 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact58 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact57 («conditional_rule.sum-locally-connected» (X := (sp2)) (Y := (ℕ)))
private theorem fact59 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact54 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact60 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact61 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact62 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact63 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact64 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact65 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact63 fact64 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact66 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  have _h154 : Nonempty (ℕ → Bool) := inferInstance
  have _h155 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic46 _ _ _ _ _ _ _ _ _ _ _ _ _ fact61 fact62 fact65 Shared02.fact35 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact67 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic47 _ _ _ fact66 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp2)) (Y := (ℕ)))
private theorem fact68 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact67 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact69 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  have _h161 : Nonempty (ℕ → Bool) := inferInstance
  have _h162 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact40 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact69 («conditional_rule.sum-totally-path-disconnected» (X := (sp2)) (Y := (ℕ)))
private theorem fact71 : ¬(TotallyDisconnectedSpace (sp2)) :=
  have _h167 : Nonempty (ℕ → Bool) := inferInstance
  have _h168 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact35 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact72 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact71 («conditional_rule.sum-totally-disconnected» (X := (sp2)) (Y := (ℕ)))
private theorem fact73 : ¬(TotallySeparatedSpace (sp2)) :=
  have _h173 : Nonempty (ℕ → Bool) := inferInstance
  have _h174 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact41 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ fact73 («conditional_rule.sum-totally-separated» (X := (sp2)) (Y := (ℕ)))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h179 : Nonempty (ℕ → Bool) := inferInstance
  have _h180 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ Shared02.fact43 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ fact75 («conditional_rule.sum-zero-dimensional» (X := (sp2)) (Y := (ℕ)))
private theorem fact77 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact78 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h187 : Nonempty (ℕ → Bool) := inferInstance
  have _h188 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic55 _ _ _ fact77 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic47 _ _ _ fact78 («conditional_rule.sum-scattered» (X := (sp2)) (Y := (ℕ)))
private theorem fact80 : ¬(DiscreteTopology (sp2)) :=
  have _h193 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic85 _ _ fact64 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact81 : ¬(DiscreteTopology (sp1)) :=
  propLogic47 _ _ _ fact80 («conditional_rule.sum-discrete» (X := (sp2)) (Y := (ℕ)))
private theorem fact82 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  have _h198 : Nonempty (ℕ → Bool) := inferInstance
  have _h199 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact36 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact83 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ fact82 («conditional_rule.sum-punctiform» (X := (sp2)) (Y := (ℕ)))
private theorem fact84 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact55 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact85 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact86 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := (sp2)) (Y := (ℕ)))
private theorem fact87 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact88 : RegularSpace (sp2) :=
  propLogic14 _ _ _ fact87 Shared02.fact4 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact89 : RegularSpace (sp1) :=
  propLogic64 _ _ _ fact88 Shared01.fact27 («conditional_rule.sum-regular» (X := (sp2)) (Y := (ℕ)))
private theorem fact90 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact91 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic14 _ _ _ fact90 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic64 _ _ _ fact91 Shared01.fact28 («conditional_rule.sum-weakly-locally-compact» (X := (sp2)) (Y := (ℕ)))
private theorem fact93 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact89 fact92 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact94 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact95 : SigmaCompactSpace (sp2) :=
  propLogic14 _ _ _ fact94 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : SigmaCompactSpace (sp1) :=
  propLogic64 _ _ _ fact95 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := (sp2)) (Y := (ℕ)))
private theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared01.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (sp2)) (Y := (ℕ)))
private theorem fact98 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp2)) (Y := (ℕ)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h234 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h234
  have h235 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h235
  have _h233 : Nonempty (sp2) := inferInstance
  have h237 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h237
  have _h236 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h237
    exact (inferInstance))
  propLogic69 _ _ _ fact57 Shared01.fact30 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp2)) (Y := (ℕ)))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact101 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact102 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic14 _ _ _ fact101 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact103 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic55 _ _ _ fact65 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact104 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h251 : Nonempty (ℕ → Bool) := inferInstance
  have _h252 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic60 _ _ _ _ _ _ _ _ _ _ _ _ fact104 fact101 Shared02.fact11 Shared02.fact14 Shared02.fact15 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ fact102 Shared01.fact13 fact103 Shared01.fact2 fact105 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp2)) (Y := (ℕ)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (sp2)) (Y := (ℕ)))
private theorem fact109 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact110 : SecondCountableTopology (sp2) :=
  propLogic14 _ _ _ fact109 Shared02.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : SecondCountableTopology (sp1) :=
  propLogic64 _ _ _ fact110 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (sp2)) (Y := (ℕ)))
private theorem fact112 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  have _h268 : Nonempty (ℕ → Bool) := inferInstance
  have _h269 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic49 _ _ _ Shared02.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact113 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ fact112 («conditional_rule.sum-embeddable-in-real-line» (X := (sp2)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h272 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h259 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact111 fact113 h272
  exact h259
private theorem fact115 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact116 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact117 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic65 _ _ _ _ _ _ _ _ fact115 fact116 Shared02.fact1 Shared02.fact21 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact118 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic64 _ _ _ fact117 Shared01.fact18 («conditional_rule.sum-dim-at-most-one» (X := (sp2)) (Y := (ℕ)))
private theorem fact119 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic66 _ _ _ _ _ _ _ _ fact115 fact116 Shared02.fact1 Shared02.fact22 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact120 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact119 Shared01.fact19 («conditional_rule.sum-finite-dimensional» (X := (sp2)) (Y := (ℕ)))
private theorem fact121 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact122 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact123 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic14 _ _ _ fact122 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact124 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact123 Shared01.fact17 («conditional_rule.sum-countable-dimensional» (X := (sp2)) (Y := (ℕ)))
private theorem fact125 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact126 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact46 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact127 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact128 : PerfectlyNormalSpace (sp2) :=
  propLogic67 _ _ _ _ _ _ _ _ fact115 fact125 fact127 Shared02.fact1 Shared02.fact18 Shared02.fact8 fact109 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact129 : CompletelyNormalSpace (sp2) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp2)))
private theorem fact130 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic12 _ _ _ _ fact110 fact129 fact123 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp2)))
private theorem fact131 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact130 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp2)) (Y := (ℕ)))
private theorem fact132 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic14 _ _ _ fact60 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact133 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic64 _ _ _ fact132 Shared01.fact5 («conditional_rule.sum-completely-metrizable» (X := (sp2)) (Y := (ℕ)))
private theorem fact134 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic64 _ _ _ fact102 Shared01.fact13 («conditional_rule.sum-separable» (X := (sp2)) (Y := (ℕ)))
private theorem fact135 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic24 _ _ Shared03.fact6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompactCubes)))
private theorem fact136 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes) :=
  propLogic7 _ _ Shared03.fact17 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)))
private theorem fact137 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_homogeneousSpace
private theorem fact138 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes) :=
  propLogic24 _ _ fact137 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact139 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes) :=
  propLogic24 _ _ fact138 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CompactCubes)))
private theorem fact140 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic50 _ _ Shared03.fact50 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact141 : ¬(PreconnectedSpace (sp2)) :=
  have _h322 : Nonempty (ℕ → Bool) := inferInstance
  have _h323 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic55 _ _ _ fact140 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact142 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic50 _ _ Shared03.fact51 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem fact143 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h328 : Nonempty (ℕ → Bool) := inferInstance
  have _h329 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic55 _ _ _ fact142 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact144 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → Bool)))
private theorem fact145 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact144 Shared02.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact146 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact145 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp2)))
private theorem fact147 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic24 _ _ fact142 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
private theorem fact148 : ¬(ContractibleSpace (sp2)) :=
  propLogic55 _ _ _ fact147 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact149 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic76 _ _ _ _ Shared03.fact59 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem fact150 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic82 _ _ _ fact149 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact151 : CompactSpace (sp2) :=
  propLogic14 _ _ _ fact115 Shared02.fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact152 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact87 fact90 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact153 : LocallyCompactSpace (sp2) :=
  propLogic14 _ _ _ fact152 Shared02.fact32 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact154 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact155 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact125 fact61 fact94 fact154 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact156 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic54 _ _ _ fact155 Shared02.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact157 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h356 : Nonempty (ℕ → Bool) := inferInstance
  have _h357 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic110 _ _ _ _ _ _ _ _ _ _ _ _ fact104 Shared02.fact11 Shared02.fact15 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact158 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact160 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact115 fact116 fact109 fact62 fact65 fact64 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact161 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h366 : Nonempty (ℕ → Bool) := inferInstance
  have _h367 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic82 _ _ _ fact160 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact162 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h370 : Nonempty (ℕ → Bool) := inferInstance
  have _h371 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ _ _ Shared02.fact1 Shared02.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact163 : ¬(PreconnectedSpace (sp0)) :=
  have h375 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h375
  have h376 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h376
  have _h374 : Nonempty (sp2) := inferInstance
  have h378 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h378
  have _h377 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h378
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h382 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h382
  have h383 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h383
  have _h381 : Nonempty (sp2) := inferInstance
  have h385 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h385
  have _h384 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h385
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact165 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact57 («conditional_rule.sum-locally-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact166 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic24 _ _ fact163 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact167 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ fact66 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp2)) (Y := (Bool)))
private theorem fact168 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact167 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact169 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact69 («conditional_rule.sum-totally-path-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact170 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact71 («conditional_rule.sum-totally-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact171 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ fact73 («conditional_rule.sum-totally-separated» (X := (sp2)) (Y := (Bool)))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact75 («conditional_rule.sum-zero-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ fact78 («conditional_rule.sum-scattered» (X := (sp2)) (Y := (Bool)))
private theorem fact174 : ¬(DiscreteTopology (sp0)) :=
  propLogic47 _ _ _ fact80 («conditional_rule.sum-discrete» (X := (sp2)) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ fact82 («conditional_rule.sum-punctiform» (X := (sp2)) (Y := (Bool)))
private theorem fact176 : ¬(ContractibleSpace (sp0)) :=
  propLogic24 _ _ fact164 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact177 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact178 : CompactSpace (sp0) :=
  propLogic64 _ _ _ fact151 Shared03.fact43 («conditional_rule.sum-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact179 : RegularSpace (sp0) :=
  propLogic64 _ _ _ fact88 Shared03.fact70 («conditional_rule.sum-regular» (X := (sp2)) (Y := (Bool)))
private theorem fact180 : WeaklyLocallyCompactSpace (sp0) :=
  propLogic64 _ _ _ fact91 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact181 : LocallyCompactSpace (sp0) :=
  propLogic1 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp0)))
private theorem fact182 : SigmaCompactSpace (sp0) :=
  propLogic64 _ _ _ fact95 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact184 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact185 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h429 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h429
  have h430 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h430
  have _h428 : Nonempty (sp2) := inferInstance
  have h432 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h432
  have _h431 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h432
    exact (inferInstance))
  propLogic69 _ _ _ fact57 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp2)) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact185 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact187 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ fact102 Shared03.fact73 fact103 Shared03.fact44 fact105 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp2)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact186 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact189 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact190 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ fact151 Shared03.fact43 fact162 («conditional_rule.sum-linearly-orderable-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact191 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ fact112 («conditional_rule.sum-embeddable-in-real-line» (X := (sp2)) (Y := (Bool)))
private theorem fact192 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic64 _ _ _ fact117 Shared03.fact57 («conditional_rule.sum-dim-at-most-one» (X := (sp2)) (Y := (Bool)))
private theorem fact193 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact119 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact194 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact123 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact195 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic64 _ _ _ fact130 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact196 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic64 _ _ _ fact132 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (sp2)) (Y := (Bool)))
private theorem fact197 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic64 _ _ _ fact102 Shared03.fact73 («conditional_rule.sum-separable» (X := (sp2)) (Y := (Bool)))
private theorem fact198 : ¬(PreconnectedSpace (sp5)) :=
  have _h459 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h461 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h461
  have _h460 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h461
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact199 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h464 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h466 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h466
  have _h465 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h466
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact200 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact201 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic24 _ _ fact198 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact202 : T1Space (sp5) :=
  propLogic64 _ _ _ Shared02.fact19 Shared01.fact42 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact203 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact204 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic23 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact205 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact206 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact208 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact209 : ¬(DiscreteTopology (sp5)) :=
  propLogic47 _ _ _ Shared02.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact210 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact211 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic64 _ _ _ Shared02.fact20 Shared01.fact21 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact212 : ¬(ContractibleSpace (sp5)) :=
  propLogic24 _ _ fact199 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact213 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact198 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact214 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact215 : RegularSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact4 Shared01.fact27 («conditional_rule.sum-regular» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact216 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact6 Shared01.fact28 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact217 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact218 : SigmaCompactSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact17 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact219 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic47 _ _ _ Shared02.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact220 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact221 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h511 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h513 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h513
  have _h512 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h513
    exact (inferInstance))
  propLogic69 _ _ _ Shared02.fact24 Shared01.fact30 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact222 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic24 _ _ fact221 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact223 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared01.fact13 Shared02.fact28 Shared01.fact2 Shared02.fact16 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact224 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic24 _ _ fact222 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact225 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic86 _ _ _ Shared02.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact226 : SecondCountableTopology (sp5) :=
  propLogic64 _ _ _ Shared02.fact14 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact227 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic47 _ _ _ Shared02.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h528 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * - 
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h523 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact226 fact227 h528
  exact h523
private theorem fact229 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact21 Shared01.fact18 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact230 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact22 Shared01.fact19 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact231 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact23 Shared01.fact17 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact232 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact42 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact233 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact7 Shared01.fact5 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact234 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic64 _ _ _ Shared02.fact39 Shared01.fact13 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact235 : ¬(PreconnectedSpace (sp4)) :=
  have _h542 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h544 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h544
  have _h543 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h544
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact236 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h547 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h549 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h549
  have _h548 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h549
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact237 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact238 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic24 _ _ fact235 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact239 : T1Space (sp4) :=
  propLogic79 _ _ _ Shared02.fact19 Shared03.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact241 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic23 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp4)))
private theorem fact242 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact243 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact245 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact246 : ¬(DiscreteTopology (sp4)) :=
  propLogic55 _ _ _ Shared02.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact247 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact248 : TopologyByExample.HasCountableDispersionSet (sp4) :=
  propLogic79 _ _ _ Shared02.fact20 Shared03.fact60 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact249 : ¬(ContractibleSpace (sp4)) :=
  propLogic24 _ _ fact236 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact250 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact235 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact251 : CompactSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact1 Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact252 : RegularSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact4 Shared03.fact70 («conditional_rule.sum-regular» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact253 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact6 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact254 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact255 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact17 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic55 _ _ _ Shared02.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact257 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact258 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h594 : Nonempty TopologyByExample.CombSpace := inferInstance
  have h596 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h596
  have _h595 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h596
    exact (inferInstance))
  propLogic81 _ _ _ Shared02.fact24 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic24 _ _ fact258 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact260 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared03.fact73 Shared02.fact28 Shared03.fact44 Shared02.fact16 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic24 _ _ fact259 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact262 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic82 _ _ _ Shared02.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact263 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic108 _ _ _ _ _ Shared02.fact1 Shared03.fact43 Shared02.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact264 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic55 _ _ _ Shared02.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact265 : TopologyByExample.DimAtMostOneSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact21 Shared03.fact57 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact266 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact22 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact267 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact23 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact268 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact42 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact269 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact7 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
private theorem fact270 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ Shared02.fact39 Shared03.fact73 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (Bool)))
-- 0000000000000000000000000000011: sum(baire-space, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact0, fact1, fact3, fact4, fact6, fact7, fact8, fact9, fact10, fact12, fact14, fact15, fact5, fact16, fact17, fact19, fact22, fact24, fact25, fact28, fact30, fact31, fact33, fact34, fact38, fact42, fact41, fact43, fact44, fact46, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  Core.mk_realises 1610612736 (dec_false fact0) (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact5) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_false fact33) (dec_false fact34) (dec_false fact38) (dec_false fact42) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_true fact46) (dec_true fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612736 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact52, fact53⟩, realises1⟩
-- 0000000000000000110100000001111: sum(product(cantor-set, comb-space), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ))) := ⟨fact54, fact55, fact58, fact59, fact68, fact70, fact72, fact74, fact76, fact79, fact81, fact83, fact67, fact84, fact85, fact86, fact93, fact96, fact97, fact98, fact99, fact100, fact106, fact107, fact108, fact114, fact113, fact118, fact120, fact124, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)) = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  Core.mk_realises 2013986816 (dec_false fact54) (dec_false fact55) (dec_false fact58) (dec_false fact59) (dec_false fact68) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact79) (dec_false fact81) (dec_false fact83) (dec_false fact67) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact93) (dec_true fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact114) (dec_false fact113) (dec_true fact118) (dec_true fact120) (dec_true fact124) (dec_true fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013986816 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ)), inferInstance, ⟨fact133, fact134⟩, realises24⟩
-- 0000000000000001110000000000011: compact-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(PreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(LocallyConnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CompactCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes)) ∧ (¬(DiscreteTopology TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes)) ∧ (¬(ContractibleSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes)) ∧ (CompactSpace TopologyByExample.CompactCubes) ∧ (LocallyCompactSpace TopologyByExample.CompactCubes) ∧ (SigmaCompactSpace TopologyByExample.CompactCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes) := ⟨Shared03.fact6, Shared03.fact7, Shared03.fact13, fact135, fact136, Shared03.fact32, Shared03.fact33, Shared03.fact36, Shared03.fact38, Shared03.fact34, Shared03.fact14, Shared03.fact29, Shared03.fact17, Shared03.fact8, Shared03.fact16, Shared03.fact2, Shared03.fact24, Shared03.fact26, Shared03.fact28, Shared03.fact18, fact137, fact138, Shared03.fact9, fact139, Shared03.fact30, Shared03.fact21, Shared03.fact15, Shared03.fact12, Shared03.fact11, Shared03.fact10, Shared03.fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (TopologyByExample.CompactCubes) = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  Core.mk_realises 1610842112 (dec_false Shared03.fact6) (dec_false Shared03.fact7) (dec_false Shared03.fact13) (dec_false fact135) (dec_false fact136) (dec_false Shared03.fact32) (dec_false Shared03.fact33) (dec_false Shared03.fact36) (dec_false Shared03.fact38) (dec_false Shared03.fact34) (dec_false Shared03.fact14) (dec_false Shared03.fact29) (dec_false Shared03.fact17) (dec_false Shared03.fact8) (dec_false Shared03.fact16) (dec_true Shared03.fact2) (dec_true Shared03.fact24) (dec_true Shared03.fact26) (dec_false Shared03.fact28) (dec_false Shared03.fact18) (dec_false fact137) (dec_false fact138) (dec_false Shared03.fact9) (dec_false fact139) (dec_false Shared03.fact30) (dec_false Shared03.fact21) (dec_false Shared03.fact15) (dec_false Shared03.fact12) (dec_false Shared03.fact11) (dec_true Shared03.fact10) (dec_true Shared03.fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610842112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactCubes), inferInstance, ⟨Shared03.fact0, Shared03.fact35⟩, realises27⟩
-- 0000000000000001110000000001111: product(cantor-set, comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) := ⟨fact141, fact143, fact57, fact145, fact146, fact69, fact71, fact73, fact75, fact78, fact80, fact82, fact66, fact148, fact150, fact151, fact153, fact95, fact156, fact103, fact157, fact158, fact105, fact159, fact161, fact162, fact112, fact117, fact119, fact123, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CombSpace)) = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  Core.mk_realises 2013495296 (dec_false fact141) (dec_false fact143) (dec_false fact57) (dec_false fact145) (dec_false fact146) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact78) (dec_false fact80) (dec_false fact82) (dec_false fact66) (dec_false fact148) (dec_false fact150) (dec_true fact151) (dec_true fact153) (dec_true fact95) (dec_false fact156) (dec_false fact103) (dec_false fact157) (dec_false fact158) (dec_false fact105) (dec_false fact159) (dec_false fact161) (dec_false fact162) (dec_false fact112) (dec_true fact117) (dec_true fact119) (dec_true fact123) (dec_true fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact132, fact102⟩, realises28⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨fact163, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact167, fact176, fact177, fact178, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact167) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_true fact181) (dec_true fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨fact196, fact197⟩, realises32⟩
-- 0000000000001000110100000001111: sum(comb-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) := ⟨fact198, fact199, fact200, fact201, fact204, fact203, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact228, fact227, fact229, fact230, fact231, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ)) = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  Core.mk_realises 2013990912 (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact204) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact217) (dec_true fact218) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact228) (dec_false fact227) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_true fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ)), inferInstance, ⟨fact233, fact234⟩, realises42⟩
-- 0000000000001001110100000001111: sum(comb-space, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (Bool))) := ⟨fact235, fact236, fact237, fact238, fact241, fact240, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (Bool)) = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  Core.mk_realises 2014023680 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact241) (dec_false fact240) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_true fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_true fact267) (dec_true fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (Bool)), inferInstance, ⟨fact269, fact270⟩, realises46⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
