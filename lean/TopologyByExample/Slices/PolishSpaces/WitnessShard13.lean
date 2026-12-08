/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.RealPower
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private noncomputable abbrev sp1 := (ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp2 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)
private noncomputable abbrev sp3 := ((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private theorem fact0 : ¬(PreconnectedSpace (sp2)) :=
  have _h2 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h3 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h6 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h7 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic43 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact40 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact35 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact41 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(DiscreteTopology (sp2)) :=
  propLogic47 _ _ _ Shared02.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact36 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact14 : ¬(ContractibleSpace (sp2)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact16 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact82 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact17 : ¬(CompactSpace (sp2)) :=
  propLogic43 _ _ _ fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact19 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic43 _ _ _ fact18 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact20 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic24 _ _ fact19 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact21 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact22 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic43 _ _ _ fact21 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact33 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact24 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact25 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic57 _ _ fact24 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact26 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic58 _ _ _ Shared02.fact28 fact25 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact27 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic91 _ _ _ Shared00.fact102 Shared00.fact87 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h58 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h59 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic69 _ _ _ Shared02.fact24 fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact29 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact28 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact30 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact109 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic61 _ _ _ _ _ _ _ _ _ _ Shared02.fact39 fact30 Shared02.fact32 fact24 Shared02.fact16 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact29 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic86 _ _ _ Shared02.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact34 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact110 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact35 : SecondCountableTopology (sp2) :=
  propLogic64 _ _ _ Shared02.fact14 fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact36 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic47 _ _ _ Shared02.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h78 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h71 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact35 fact36 h78
  exact h71
private theorem fact38 : RegularSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact106 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact39 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact103 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact40 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact41 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact42 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact43 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic29 _ _ _ _ fact34 fact41 fact42 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact44 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic30 _ _ _ _ fact34 fact38 fact43 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact45 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact44 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact46 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic43 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact47 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ fact44 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact48 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ fact43 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact49 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic43 _ _ _ fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact83 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic64 _ _ _ Shared02.fact7 fact50 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic64 _ _ _ Shared02.fact39 fact30 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact53 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h108 : Nonempty (ℕ → Bool) := inferInstance
  have _h109 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact54 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h112 : Nonempty (ℕ → Bool) := inferInstance
  have _h113 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact55 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact56 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic47 _ _ _ fact55 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact57 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact53 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact59 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact60 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact114 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact60 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact62 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact113 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem fact63 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact62 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact64 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact115 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem fact65 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact64 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact66 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact117 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact67 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact66 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact68 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact69 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic47 _ _ _ fact68 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact70 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact71 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic47 _ _ _ fact70 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact72 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact60 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact73 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact72 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact74 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact54 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact75 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact76 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact16 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact77 : ¬(WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact18 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact78 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact77 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact79 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact21 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact80 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact82 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact83 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact84 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact85 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact80 fact82 fact83 fact84 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact86 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic47 _ _ _ fact85 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact87 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact88 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact87 fact70 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact89 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic58 _ _ _ fact88 fact25 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h184 : Nonempty (ℕ → Bool) := inferInstance
  have _h185 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic69 _ _ _ fact55 fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact92 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact93 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact94 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact95 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact96 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h199 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ _ _ _ _ fact92 fact93 fact94 fact95 fact88 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact97 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
private theorem fact98 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic1 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic24 _ _ fact91 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact92 fact93 fact94 fact95 fact88 fact70 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact101 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic86 _ _ _ fact100 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact102 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic64 _ _ _ fact94 fact34 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact103 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact104 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h213 : (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) := by
    clear * - 
    let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
  have h208 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) fact102 fact104 h213
  exact h208
private theorem fact106 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact107 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact44 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact108 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact43 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact109 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic43 _ _ _ fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact110 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic64 _ _ _ fact81 fact50 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact111 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact112 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic64 _ _ _ fact111 fact30 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact113 : ¬(PreconnectedSpace (sp0)) :=
  have h230 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h230
  have _h229 : Nonempty (sp2) := inferInstance
  have h232 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h232
  have _h231 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h232
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact114 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h236 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h236
  have _h235 : Nonempty (sp2) := inferInstance
  have h238 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h238
  have _h237 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h238
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact115 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp2)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic24 _ _ fact113 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact117 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic47 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp2)) (Y := (Bool)))
private theorem fact118 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact117 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact119 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact120 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic47 _ _ _ fact8 («conditional_rule.sum-totally-disconnected» (X := (sp2)) (Y := (Bool)))
private theorem fact121 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic47 _ _ _ fact9 («conditional_rule.sum-totally-separated» (X := (sp2)) (Y := (Bool)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact10 («conditional_rule.sum-zero-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact123 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic47 _ _ _ fact11 («conditional_rule.sum-scattered» (X := (sp2)) (Y := (Bool)))
private theorem fact124 : ¬(DiscreteTopology (sp0)) :=
  propLogic47 _ _ _ fact12 («conditional_rule.sum-discrete» (X := (sp2)) (Y := (Bool)))
private theorem fact125 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic47 _ _ _ fact13 («conditional_rule.sum-punctiform» (X := (sp2)) (Y := (Bool)))
private theorem fact126 : ¬(ContractibleSpace (sp0)) :=
  propLogic24 _ _ fact114 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact127 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact128 : ¬(CompactSpace (sp0)) :=
  propLogic47 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact129 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic47 _ _ _ fact19 («conditional_rule.sum-weakly-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact130 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact129 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact131 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic47 _ _ _ fact22 («conditional_rule.sum-sigma-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact132 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (sp2)) (Y := (Bool)))
private theorem fact133 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact134 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h280 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h280
  have _h279 : Nonempty (sp2) := inferInstance
  have h282 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h282
  have _h281 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h282
    exact (inferInstance))
  propLogic69 _ _ _ fact2 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp2)) (Y := (Bool)))
private theorem fact135 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact134 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact136 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ fact52 Shared03.fact73 fact26 Shared03.fact44 fact31 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp2)) (Y := (Bool)))
private theorem fact137 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact135 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (sp2)) (Y := (Bool)))
private theorem fact139 : SecondCountableTopology (sp0) :=
  propLogic64 _ _ _ fact35 Shared03.fact72 («conditional_rule.sum-second-countable» (X := (sp2)) (Y := (Bool)))
private theorem fact140 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic47 _ _ _ fact36 («conditional_rule.sum-embeddable-in-real-line» (X := (sp2)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h297 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h292 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact139 fact140 h297
  exact h292
private theorem fact142 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic47 _ _ _ fact46 («conditional_rule.sum-dim-at-most-one» (X := (sp2)) (Y := (Bool)))
private theorem fact143 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact47 («conditional_rule.sum-finite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact144 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact48 («conditional_rule.sum-countable-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact145 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic47 _ _ _ fact49 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp2)) (Y := (Bool)))
private theorem fact146 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic64 _ _ _ fact51 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (sp2)) (Y := (Bool)))
private theorem fact147 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic64 _ _ _ fact52 Shared03.fact73 («conditional_rule.sum-separable» (X := (sp2)) (Y := (Bool)))
private theorem fact148 : ¬(PreconnectedSpace (sp3)) :=
  have h312 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h312
  have _h311 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h314 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h314
  have _h313 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h314
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact149 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h318 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h318
  have _h317 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h320 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h320
  have _h319 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h320
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact150 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic47 _ _ _ fact56 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact151 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic24 _ _ fact148 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact152 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic47 _ _ _ fact58 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact153 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact154 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic47 _ _ _ fact61 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact155 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic47 _ _ _ fact63 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact156 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic47 _ _ _ fact65 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ fact67 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic47 _ _ _ fact69 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact159 : ¬(DiscreteTopology (sp3)) :=
  propLogic47 _ _ _ fact71 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact160 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic47 _ _ _ fact73 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact161 : ¬(ContractibleSpace (sp3)) :=
  propLogic24 _ _ fact149 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact162 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact148 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact163 : ¬(CompactSpace (sp3)) :=
  propLogic47 _ _ _ fact76 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact164 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic47 _ _ _ fact77 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact165 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic24 _ _ fact164 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact166 : ¬(SigmaCompactSpace (sp3)) :=
  propLogic47 _ _ _ fact79 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact167 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact168 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact169 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h362 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h362
  have _h361 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h364 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h364
  have _h363 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h364
    exact (inferInstance))
  propLogic69 _ _ _ fact56 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact170 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic24 _ _ fact169 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact171 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact98 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact172 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic24 _ _ fact170 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact173 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact174 : SecondCountableTopology (sp3) :=
  propLogic64 _ _ _ fact102 Shared03.fact72 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic47 _ _ _ fact104 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h379 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h374 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact174 fact175 h379
  exact h374
private theorem fact177 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic47 _ _ _ fact106 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ fact107 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ fact108 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  propLogic47 _ _ _ fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact181 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic64 _ _ _ fact110 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact182 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic64 _ _ _ fact112 Shared03.fact73 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact183 : ¬(PreconnectedSpace (sp1)) :=
  have _h393 : Nonempty (ℕ → Bool) := inferInstance
  have _h394 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact184 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h397 : Nonempty (ℕ → Bool) := inferInstance
  have _h398 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact185 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic55 _ _ _ fact55 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact186 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact183 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact187 : T1Space (sp1) :=
  propLogic79 _ _ _ fact95 Shared02.fact118 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact188 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact141 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact189 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic23 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact190 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact140 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact191 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact142 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact129 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact193 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic55 _ _ _ fact68 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact194 : ¬(DiscreteTopology (sp1)) :=
  propLogic55 _ _ _ fact70 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact195 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact138 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact196 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact197 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact198 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic79 _ _ _ fact197 Shared02.fact125 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact199 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact184 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact200 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact183 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact201 : CompactSpace (sp1) :=
  propLogic79 _ _ _ fact92 Shared02.fact105 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact202 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact203 : RegularSpace (sp1) :=
  propLogic79 _ _ _ fact202 Shared02.fact124 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact204 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact205 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic79 _ _ _ fact204 Shared02.fact133 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact206 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact203 fact205 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact207 : SigmaCompactSpace (sp1) :=
  propLogic79 _ _ _ fact83 Shared02.fact123 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact208 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic55 _ _ _ fact85 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact209 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic54 _ _ _ fact88 Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact210 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h451 : Nonempty (ℕ → Bool) := inferInstance
  have _h452 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic143 _ _ _ _ _ _ _ _ _ _ _ fact210 Shared02.fact110 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact212 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact211 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h457 : Nonempty (ℕ → Bool) := inferInstance
  have _h458 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ fact111 Shared02.fact119 fact210 Shared02.fact110 Shared02.fact122 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact212 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact215 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic82 _ _ _ fact100 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact216 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic145 _ _ _ _ _ fact92 Shared02.fact105 Shared02.fact115 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic48 _ _ _ Shared02.fact114 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact218 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact219 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic79 _ _ _ fact218 Shared02.fact126 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact220 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact221 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ fact220 Shared02.fact127 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact222 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact223 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic79 _ _ _ fact222 Shared02.fact128 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact224 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h483 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h482 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact224 h483
    exact h482
private theorem fact226 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact94 fact225 fact222 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact227 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ fact226 Shared02.fact143 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact228 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic79 _ _ _ fact81 Shared02.fact103 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact229 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic79 _ _ _ fact111 Shared02.fact119 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact230 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h491 : Nonempty (ℕ → ℝ) := inferInstance
  have h493 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h493
  have _h492 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h493
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h496 : Nonempty (ℕ → ℝ) := inferInstance
  have h498 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h498
  have _h497 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h498
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact232 : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact27 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact233 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact230 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact234 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact235 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact236 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact60 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact237 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact62 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact238 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact64 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact239 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact66 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact240 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic45 _ _ Shared00.fact91 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact241 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact240 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact242 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic45 _ _ Shared00.fact91 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact243 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact242 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact244 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact72 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact245 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact231 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact246 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact247 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact16 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact248 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact18 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact249 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact248 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact250 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact21 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic48 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact252 : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact253 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h543 : Nonempty (ℕ → ℝ) := inferInstance
  have h545 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h545
  have _h544 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h545
    exact (inferInstance))
  propLogic105 _ _ _ _ _ fact62 Shared03.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact254 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact253 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact255 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic14 _ _ _ fact97 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact256 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic24 _ _ fact254 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact257 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic49 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact258 : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact34 Shared03.fact72 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact103 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h560 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) := by
    clear * - 
    let X : Type _ := (ℕ → ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
  have h555 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) fact258 fact259 h560
  exact h555
private theorem fact261 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact44 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact263 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact43 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact264 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic55 _ _ _ fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact50 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact266 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic79 _ _ _ fact30 Shared03.fact73 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact267 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h575 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h575
  have _h574 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h575
    exact (inferInstance))
  have _h576 : Nonempty unitInterval := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact268 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have h580 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h580
  have _h579 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h580
    exact (inferInstance))
  have _h581 : Nonempty unitInterval := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact269 : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact30 Shared03.fact107 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact270 : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic24 _ _ fact267 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact271 : T1Space (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact42 Shared03.fact102 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact272 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic169 _ _ _ Shared03.fact118 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact273 : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogic23 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem fact274 : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic169 _ _ _ Shared03.fact117 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact275 : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic169 _ _ _ Shared03.fact119 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact276 : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic169 _ _ _ Shared03.fact121 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact277 : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic169 _ _ _ Shared03.fact111 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact278 : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic169 _ _ _ Shared03.fact97 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact279 : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic169 _ _ _ Shared03.fact109 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact280 : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact21 Shared03.fact100 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact281 : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogic24 _ _ fact268 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact282 : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogic7 _ _ fact267 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact283 : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic168 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact284 : RegularSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact27 Shared03.fact110 («conditional_rule.sum-regular» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact285 : WeaklyLocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact28 Shared03.fact86 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact286 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic1 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ ⊕ unitInterval)))
private theorem fact287 : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact40 Shared03.fact115 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact288 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogic168 _ _ _ Shared01.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact289 : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogic173 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have h627 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h627
  have _h626 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h627
    exact (inferInstance))
  have _h628 : Nonempty unitInterval := inferInstance
  propLogic109 _ _ _ _ _ Shared01.fact36 Shared03.fact117 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic24 _ _ fact290 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact292 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic174 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact13 Shared03.fact114 Shared01.fact2 Shared03.fact104 Shared03.fact92 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogic24 _ _ fact291 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogic171 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact295 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem fact296 : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact16 Shared03.fact93 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact297 : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact18 Shared03.fact96 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact298 : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact19 Shared03.fact99 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact299 : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact17 Shared03.fact94 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact300 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact44 Shared03.fact120 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact301 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact5 Shared03.fact87 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact302 : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic167 _ _ _ Shared01.fact13 Shared03.fact114 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact303 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ Shared02.fact111 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact304 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic14 _ _ _ Shared02.fact112 Shared02.fact136 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RigidDendrite)))
private theorem fact305 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic37 _ _ _ fact304 Shared02.fact130 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact306 : T0Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ Shared02.fact118 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RigidDendrite)))
private theorem fact307 : NormalSpace TopologyByExample.RigidDendrite :=
  propLogic4 _ _ _ Shared02.fact105 Shared02.fact112 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidDendrite)))
private theorem fact308 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite) :=
  propLogic175 _ _ _ _ _ fact306 fact307 Shared02.fact135 Shared02.fact139 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.RigidDendrite)))
private theorem fact309 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ Shared02.fact132 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact310 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic28 _ _ _ Shared02.fact109 Shared02.fact121 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
-- 0000000000000000000000000000000: sum(comb-space, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)))) := ⟨fact0, fact1, fact2, fact3, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact5, fact14, fact15, fact17, fact20, fact22, fact23, fact26, fact28, fact29, fact31, fact32, fact33, fact37, fact36, fact46, fact47, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact5) (dec_false fact14) (dec_false fact15) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_false fact23) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact37) (dec_false fact36) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact51, fact52⟩, realises0⟩
-- 0000000000000000000000100000000: sum(cantor-set, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) := ⟨fact53, fact54, fact56, fact57, fact59, fact61, fact63, fact65, fact67, fact69, fact71, fact73, fact58, fact74, fact75, fact76, fact78, fact79, fact86, fact89, fact90, fact91, fact98, fact99, fact101, fact105, fact104, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact58) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact79) (dec_false fact86) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact98) (dec_false fact99) (dec_false fact101) (dec_false fact105) (dec_false fact104) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact110, fact112⟩, realises3⟩
-- 0000000000000000000100000000000: sum(sum(comb-space, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact113, fact114, fact115, fact116, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact117, fact126, fact127, fact128, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact141, fact140, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact117) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact141) (dec_false fact140) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact146, fact147⟩, realises5⟩
-- 0000000000000000000100100000000: sum(sum(cantor-set, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact148, fact149, fact150, fact151, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact152, fact161, fact162, fact163, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact176, fact175, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact152) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact176) (dec_false fact175) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact181, fact182⟩, realises8⟩
-- 0000000000001001110000000001111: sum(cantor-set, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite))) := ⟨fact183, fact184, fact185, fact186, fact189, fact188, fact190, fact191, fact192, fact193, fact194, fact195, fact198, fact199, fact200, fact201, fact206, fact207, fact208, fact209, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact219, fact221, fact223, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  Core.mk_realises 2013499392 (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact189) (dec_false fact188) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_true fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact219) (dec_true fact221) (dec_true fact223) (dec_true fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, ⟨fact228, fact229⟩, realises44⟩
-- 0010000000000000000100100000000: sum(real-power, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) := ⟨fact230, fact231, fact232, fact233, fact235, fact236, fact237, fact238, fact239, fact241, fact243, fact244, fact234, fact245, fact246, fact247, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact260, fact259, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℕ → ℝ) ⊕ (Bool)) = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  Core.mk_realises 4718596 (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact244) (dec_false fact234) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact260) (dec_false fact259) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (Bool)), inferInstance, ⟨fact265, fact266⟩, realises66⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨fact267, fact268, fact269, fact270, fact273, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact273) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨fact301, fact302⟩, realises85⟩
-- 1110000000001111110000001001111: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite) ∧ (ContractibleSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (LocallyCompactSpace TopologyByExample.RigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite) := ⟨Shared02.fact110, fact303, Shared02.fact135, fact305, fact308, Shared02.fact141, Shared02.fact140, Shared02.fact142, Shared02.fact129, Shared02.fact139, Shared02.fact130, Shared02.fact138, Shared02.fact125, Shared02.fact111, Shared02.fact109, Shared02.fact105, Shared02.fact134, Shared02.fact123, Shared02.fact137, Shared02.fact131, Shared02.fact132, fact309, Shared02.fact122, fact310, Shared02.fact117, Shared02.fact115, Shared02.fact114, Shared02.fact126, Shared02.fact127, Shared02.fact128, Shared02.fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  Core.mk_realises 2030301191 (dec_true Shared02.fact110) (dec_true fact303) (dec_true Shared02.fact135) (dec_false fact305) (dec_false fact308) (dec_false Shared02.fact141) (dec_false Shared02.fact140) (dec_false Shared02.fact142) (dec_false Shared02.fact129) (dec_false Shared02.fact139) (dec_false Shared02.fact130) (dec_false Shared02.fact138) (dec_true Shared02.fact125) (dec_true Shared02.fact111) (dec_true Shared02.fact109) (dec_true Shared02.fact105) (dec_true Shared02.fact134) (dec_true Shared02.fact123) (dec_false Shared02.fact137) (dec_false Shared02.fact131) (dec_false Shared02.fact132) (dec_false fact309) (dec_false Shared02.fact122) (dec_false fact310) (dec_true Shared02.fact117) (dec_false Shared02.fact115) (dec_false Shared02.fact114) (dec_true Shared02.fact126) (dec_true Shared02.fact127) (dec_true Shared02.fact128) (dec_true Shared02.fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030301191 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, ⟨Shared02.fact103, Shared02.fact119⟩, realises116⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
