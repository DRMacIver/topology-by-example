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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp1 := (TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)
private noncomputable abbrev sp2 := ((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)
private noncomputable abbrev sp3 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have _h2 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h3 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h6 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h7 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact24 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic54 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact41 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact8 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact36 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact9 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact42 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact10 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact45 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact11 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact39 («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact12 : ¬(DiscreteTopology (sp1)) :=
  propLogic48 _ _ _ Shared01.fact25 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact37 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact14 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact15 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact16 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact152 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact17 : ¬(CompactSpace (sp1)) :=
  propLogic54 _ _ _ fact16 («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic74 _ _ Shared03.fact152 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact19 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic14 _ _ fact18 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
private theorem fact20 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic54 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact21 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic74 _ _ Shared03.fact152 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact22 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic54 _ _ _ fact21 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact23 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared01.fact34 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact24 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact25 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic76 _ _ fact24 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact26 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic55 _ _ _ Shared01.fact28 fact25 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact27 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic116 _ _ _ Shared03.fact175 Shared03.fact158 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h58 : Nonempty TopologyByExample.CombSpace := inferInstance
  have _h59 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic81 _ _ _ Shared01.fact24 fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact29 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact28 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact30 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact182 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic131 _ _ _ _ _ _ _ _ _ _ Shared01.fact40 fact30 Shared01.fact33 fact24 Shared01.fact16 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact32 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact29 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic51 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact34 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact183 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact35 : SecondCountableTopology (sp1) :=
  propLogic72 _ _ _ Shared01.fact14 fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact36 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic48 _ _ _ Shared01.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h78 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h71 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact35 fact36 h78
  exact h71
private theorem fact38 : RegularSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact179 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact39 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact176 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact40 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact41 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact42 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact43 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic26 _ _ _ _ fact34 fact41 fact42 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact44 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic27 _ _ _ _ fact34 fact38 fact43 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact45 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic14 _ _ fact44 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact46 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic54 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact47 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic54 _ _ _ fact44 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact48 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic54 _ _ _ fact43 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact49 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic54 _ _ _ fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact149 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact51 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic72 _ _ _ Shared01.fact7 fact50 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic72 _ _ _ Shared01.fact40 fact30 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ → ℝ)))
private theorem fact53 : ¬(PreconnectedSpace (sp0)) :=
  have h109 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h109
  have _h108 : Nonempty (sp1) := inferInstance
  have h111 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h111
  have _h110 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h111
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact54 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h115 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h115
  have _h114 : Nonempty (sp1) := inferInstance
  have h117 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h117
  have _h116 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h117
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact55 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic48 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp1)) (Y := (Bool)))
private theorem fact56 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact53 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact57 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic48 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp1)) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact59 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic48 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (sp1)) (Y := (Bool)))
private theorem fact60 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic48 _ _ _ fact8 («conditional_rule.sum-totally-disconnected» (X := (sp1)) (Y := (Bool)))
private theorem fact61 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic48 _ _ _ fact9 («conditional_rule.sum-totally-separated» (X := (sp1)) (Y := (Bool)))
private theorem fact62 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ fact10 («conditional_rule.sum-zero-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact63 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic48 _ _ _ fact11 («conditional_rule.sum-scattered» (X := (sp1)) (Y := (Bool)))
private theorem fact64 : ¬(DiscreteTopology (sp0)) :=
  propLogic48 _ _ _ fact12 («conditional_rule.sum-discrete» (X := (sp1)) (Y := (Bool)))
private theorem fact65 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic48 _ _ _ fact13 («conditional_rule.sum-punctiform» (X := (sp1)) (Y := (Bool)))
private theorem fact66 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact54 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact67 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact68 : ¬(CompactSpace (sp0)) :=
  propLogic48 _ _ _ fact17 («conditional_rule.sum-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact69 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic48 _ _ _ fact20 («conditional_rule.sum-locally-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact70 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic48 _ _ _ fact22 («conditional_rule.sum-sigma-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (sp1)) (Y := (Bool)))
private theorem fact72 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic80 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp1)) (Y := (Bool)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h157 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h157
  have _h156 : Nonempty (sp1) := inferInstance
  have h159 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h159
  have _h158 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h159
    exact (inferInstance))
  propLogic81 _ _ _ fact2 Shared03.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp1)) (Y := (Bool)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic137 _ _ _ _ _ _ _ _ _ _ fact52 Shared03.fact69 fact26 Shared03.fact37 fact31 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp1)) (Y := (Bool)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (sp1)) (Y := (Bool)))
private theorem fact78 : SecondCountableTopology (sp0) :=
  propLogic72 _ _ _ fact35 Shared03.fact68 («conditional_rule.sum-second-countable» (X := (sp1)) (Y := (Bool)))
private theorem fact79 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic48 _ _ _ fact36 («conditional_rule.sum-embeddable-in-real-line» (X := (sp1)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h174 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h169 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact78 fact79 h174
  exact h169
private theorem fact81 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic48 _ _ _ fact46 («conditional_rule.sum-dim-at-most-one» (X := (sp1)) (Y := (Bool)))
private theorem fact82 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ fact47 («conditional_rule.sum-finite-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact83 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ fact48 («conditional_rule.sum-countable-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact84 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ fact49 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp1)) (Y := (Bool)))
private theorem fact85 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic72 _ _ _ fact51 Shared03.fact38 («conditional_rule.sum-completely-metrizable» (X := (sp1)) (Y := (Bool)))
private theorem fact86 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic72 _ _ _ fact52 Shared03.fact69 («conditional_rule.sum-separable» (X := (sp1)) (Y := (Bool)))
private theorem fact87 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h188 : Nonempty (ℕ → Bool) := inferInstance
  have _h189 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact88 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h192 : Nonempty (ℕ → Bool) := inferInstance
  have _h193 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact89 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact46 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact90 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact89 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact91 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact87 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact92 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact93 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact94 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem fact95 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact94 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact96 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact186 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem fact97 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact96 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact98 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact188 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem fact99 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact98 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact100 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact190 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact101 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact100 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact102 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact104 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact105 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact104 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact106 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic14 _ _ fact94 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact107 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact106 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact108 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact88 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact110 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact16 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact111 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact112 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact21 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact113 : T2Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact114 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact38 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact115 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact116 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact117 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact118 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact113 fact115 fact116 fact117 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact119 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic48 _ _ _ fact118 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact120 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact121 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact120 fact104 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact122 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic55 _ _ _ fact121 fact25 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  have _h262 : Nonempty (ℕ → Bool) := inferInstance
  have _h263 : Nonempty (ℕ → ℝ) := inferInstance
  propLogic81 _ _ _ fact89 fact27 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact124 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact123 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact125 : CompactSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact41 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact126 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact75 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact127 : SecondCountableTopology (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact128 : T1Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact129 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h277 : Nonempty (ℕ → Bool) := inferInstance
  propLogic95 _ _ _ _ _ _ fact125 fact126 fact127 fact128 fact121 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact130 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
private theorem fact131 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic1 _ _ _ fact129 fact130 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact132 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic14 _ _ fact124 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))))
private theorem fact133 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic79 _ _ _ _ _ fact126 fact114 fact127 fact104 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact134 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic51 _ _ _ fact133 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact135 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic72 _ _ _ fact127 fact34 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact136 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact136 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := by
  have h291 : (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) := by
    clear * - 
    let X : Type _ := (ℕ → Bool) ⊕ (ℕ → ℝ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))
  have h286 : ¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) fact135 fact137 h291
  exact h286
private theorem fact139 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact140 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact44 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact141 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact43 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact142 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic54 _ _ _ fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact143 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic72 _ _ _ fact114 fact50 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact144 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact145 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic72 _ _ _ fact144 fact30 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
private theorem fact146 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h307 : Nonempty (ℕ → ℝ) := inferInstance
  have _h308 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact147 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h311 : Nonempty (ℕ → ℝ) := inferInstance
  have _h312 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact148 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic71 _ _ _ Shared02.fact44 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact149 : ¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic60 _ _ _ fact148 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact150 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact146 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact151 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact152 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact153 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact94 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact154 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact96 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact155 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact98 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact156 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact100 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact157 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic64 _ _ Shared02.fact43 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic60 _ _ _ fact157 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact159 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic64 _ _ Shared02.fact43 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact160 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic60 _ _ _ fact159 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact161 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact106 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact162 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact147 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact163 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact146 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact164 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic73 _ _ Shared02.fact38 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact165 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic60 _ _ _ fact164 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact166 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic74 _ _ Shared02.fact38 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact167 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic14 _ _ fact166 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact168 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic60 _ _ _ fact167 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact169 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic74 _ _ Shared02.fact38 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact170 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic60 _ _ _ fact169 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact171 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic75 _ _ _ _ Shared02.fact38 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact172 : TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic63 _ _ _ fact24 fact171 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact173 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic76 _ _ fact171 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact174 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic65 _ _ _ fact25 fact173 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact175 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  have _h369 : Nonempty (ℕ → ℝ) := inferInstance
  have _h370 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic195 _ _ _ fact27 fact148 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact176 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact175 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact177 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic61 _ _ Shared02.fact39 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact178 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic61 _ _ Shared02.fact47 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact179 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic61 _ _ Shared02.fact65 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact180 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h382 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic78 _ _ _ _ _ fact177 fact178 fact179 fact171 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact181 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic21 _ _ _ fact130 fact180 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact182 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (ℕ → ℕ))))
private theorem fact183 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic61 _ _ Shared02.fact72 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact184 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic79 _ _ _ _ _ fact179 fact177 fact183 fact159 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact185 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic104 _ _ _ fact184 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact186 : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic63 _ _ _ fact34 fact183 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact187 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact136 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h398 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (ℕ → ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))
  have h393 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ))) fact186 fact187 h398
  exact h393
private theorem fact189 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact190 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact44 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact191 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact43 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact192 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic59 _ _ _ fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact193 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic63 _ _ _ fact50 fact177 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact194 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)) :=
  propLogic63 _ _ _ fact30 fact178 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (ℕ → ℕ)))
private theorem fact195 : ¬(PreconnectedSpace (sp2)) :=
  have h413 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h413
  have _h412 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h415 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h415
  have _h414 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h415
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h419 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h419
  have _h418 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h421 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h421
  have _h420 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h421
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact197 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact90 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact198 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact195 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact199 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic48 _ _ _ fact92 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact201 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact95 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact202 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact97 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact203 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic48 _ _ _ fact99 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact101 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic48 _ _ _ fact103 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact206 : ¬(DiscreteTopology (sp2)) :=
  propLogic48 _ _ _ fact105 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact207 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic48 _ _ _ fact107 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact208 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact196 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact209 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact195 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact210 : ¬(CompactSpace (sp2)) :=
  propLogic48 _ _ _ fact110 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact211 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic48 _ _ _ fact111 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact212 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic48 _ _ _ fact112 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact213 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic54 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact214 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic80 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h461 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h461
  have _h460 : Nonempty ((ℕ → Bool) ⊕ (ℕ → ℝ)) := inferInstance
  have h463 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h463
  have _h462 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h463
    exact (inferInstance))
  propLogic81 _ _ _ fact90 Shared03.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact216 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact215 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact217 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact131 Shared03.fact50 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact216 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact219 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact220 : SecondCountableTopology (sp2) :=
  propLogic72 _ _ _ fact135 Shared03.fact68 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact221 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic48 _ _ _ fact137 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h478 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h473 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact220 fact221 h478
  exact h473
private theorem fact223 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic48 _ _ _ fact139 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact224 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact140 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact225 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact141 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact226 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact142 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact227 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic72 _ _ _ fact143 Shared03.fact38 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact228 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic72 _ _ _ fact145 Shared03.fact69 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ → ℝ))) (Y := (Bool)))
private theorem fact229 : ¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h492 : Nonempty (ℕ → ℝ) := inferInstance
  have h494 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h494
  have _h493 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h494
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h497 : Nonempty (ℕ → ℝ) := inferInstance
  have h499 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h499
  have _h498 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h499
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact231 : LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact27 Shared03.fact62 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact229 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact233 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact233 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact235 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact94 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact236 : ¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact96 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact237 : ¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact98 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact238 : ¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact100 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact239 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic64 _ _ Shared03.fact163 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact240 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact239 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact241 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic64 _ _ Shared03.fact163 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact242 : ¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact241 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact243 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact106 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact244 : ¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact230 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact245 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact246 : ¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact16 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact247 : ¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact248 : ¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact21 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact249 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic60 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact250 : TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic96 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact251 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  have _h542 : Nonempty (ℕ → ℝ) := inferInstance
  have h544 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h544
  have _h543 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h544
    exact (inferInstance))
  propLogic107 _ _ _ _ _ fact96 Shared03.fact64 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact251 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact253 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic21 _ _ _ fact130 Shared03.fact50 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact254 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic14 _ _ fact252 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℝ) ⊕ (Bool))))
private theorem fact255 : ¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic104 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact256 : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact34 Shared03.fact68 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact136 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := by
  have h559 : (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) → (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) := by
    clear * - 
    let X : Type _ := (ℕ → ℝ) ⊕ (Bool)
    intro h1 h2
    let : SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))
  have h554 : ¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool))) (∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder) (SecondCountableTopology ((ℕ → ℝ) ⊕ (Bool))) fact256 fact257 h559
  exact h554
private theorem fact259 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact260 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact44 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact261 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact43 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact262 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool))) :=
  propLogic59 _ _ _ fact42 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact263 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact50 Shared03.fact38 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact264 : TopologicalSpace.SeparableSpace ((ℕ → ℝ) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact30 Shared03.fact69 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (Bool)))
private theorem fact265 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact158 («conditional_rule.countable-power-connected» (X := (ℝ)))
private theorem fact266 : TopologyByExample.PathPreconnectedSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact157 («conditional_rule.countable-power-path-connected» (X := (ℝ)))
private theorem fact267 : T1Space (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact185 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem fact268 : ¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ)) :=
  propLogic28 _ _ _ fact267 fact94 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact269 : ¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℕ → ℝ)))
private theorem fact270 : ContractibleSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_contractible
private theorem fact271 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℝ)) :=
  propLogic232 _ _ _ _ Shared03.fact162 («conditional_rule.countable-power-polish-clauses» (X := (ℝ)))
private theorem fact272 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ Shared03.fact167 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact273 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem fact274 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
private theorem fact275 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic7 _ _ fact241 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → ℝ)))
private theorem fact276 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic8 _ _ _ fact272 fact275 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (ℕ → ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := by
  have h593 : (SecondCountableTopology (ℕ → ℝ)) → (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := by
    clear * - 
    let X : Type _ := ℕ → ℝ
    intro h1 h2
    let : SecondCountableTopology (ℕ → ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))
  have h592 : ¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) (∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℝ)) fact34 fact136 h593
  exact h592
private theorem fact278 : LocallyConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ Shared00.fact135 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact279 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic37 _ _ _ Shared00.fact133 Shared00.fact127 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact280 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ Shared00.fact128 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact281 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane) :=
  propLogic9 _ _ _ Shared00.fact131 Shared00.fact127 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact282 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
private theorem fact283 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogic19 _ _ _ Shared00.fact130 Shared00.fact141 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact284 : ¬(PreconnectedSpace (sp3)) :=
  have h606 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h606
  have _h605 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h607 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact285 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h611 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h611
  have _h610 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h612 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact286 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic54 _ _ _ fact89 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact287 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic48 _ _ _ fact286 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact288 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact284 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact289 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact16 fact128 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact290 : T1Space (sp3) :=
  propLogic72 _ _ _ fact289 Shared03.fact185 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact291 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact187 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact292 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic28 _ _ _ fact290 fact291 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact293 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact186 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact294 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact188 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact190 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact181 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact297 : ¬(DiscreteTopology (sp3)) :=
  propLogic54 _ _ _ Shared03.fact164 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact298 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact178 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact299 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact300 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact301 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact17 fact300 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact302 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic72 _ _ _ fact301 Shared03.fact166 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact303 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact285 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact304 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact305 : ¬(CompactSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact152 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact306 : RegularSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact307 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact308 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact306 fact307 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact309 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact33 fact308 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact310 : LocallyCompactSpace (sp3) :=
  propLogic72 _ _ _ fact309 Shared03.fact173 («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact311 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact13 fact116 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact312 : SigmaCompactSpace (sp3) :=
  propLogic72 _ _ _ fact311 Shared03.fact171 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact313 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic54 _ _ _ Shared03.fact177 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact314 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic55 _ _ _ Shared00.fact30 fact121 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact315 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic55 _ _ _ fact314 Shared03.fact168 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact316 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h674 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h674
  have _h673 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have _h675 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic81 _ _ _ fact286 Shared03.fact175 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact317 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact316 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact318 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared00.fact12 fact129 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact319 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
private theorem fact320 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact318 fact319 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact321 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact317 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact322 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic53 _ _ _ Shared03.fact180 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact323 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact22 fact127 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact324 : SecondCountableTopology (sp3) :=
  propLogic72 _ _ _ fact323 Shared03.fact183 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact325 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic48 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact326 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic48 _ _ _ fact325 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h696 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h687 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact324 fact326 h696
  exact h687
private theorem fact328 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact329 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact18 fact328 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact330 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic72 _ _ _ fact329 Shared03.fact161 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact331 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact332 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact19 fact331 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact333 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic72 _ _ _ fact332 Shared03.fact165 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact334 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact335 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact23 fact334 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact336 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic72 _ _ _ fact335 Shared03.fact160 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact337 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h719 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h718 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact337 h719
    exact h718
private theorem fact339 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact127 fact338 fact334 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact340 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact44 fact339 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact341 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic72 _ _ _ fact340 Shared03.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact342 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact6 fact114 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact343 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic72 _ _ _ fact342 Shared03.fact149 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact344 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic72 _ _ _ Shared00.fact40 fact144 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact345 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic72 _ _ _ fact344 Shared03.fact182 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℝ)))
private theorem fact346 : ¬(PreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h732 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h733 : Nonempty Unit := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact347 : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit)) :=
  have _h736 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h737 : Nonempty Unit := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact348 : LocallyConnectedSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact175 Shared00.fact97 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (Unit)))
private theorem fact349 : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact346 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact350 : T1Space (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact185 Shared00.fact105 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (Unit)))
private theorem fact351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact187 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact352 : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit)) :=
  propLogic28 _ _ _ fact350 fact351 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ Unit)))
private theorem fact353 : ¬(TotallyDisconnectedSpace (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact186 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (Unit)))
private theorem fact354 : ¬(TotallySeparatedSpace (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact188 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (Unit)))
private theorem fact355 : ¬(ZeroDimensionalSpace (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact190 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact356 : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact181 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (Unit)))
private theorem fact357 : ¬(DiscreteTopology (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact164 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (Unit)))
private theorem fact358 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact178 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (Unit)))
private theorem fact359 : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact166 Shared00.fact94 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (Unit)))
private theorem fact360 : ¬(ContractibleSpace (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact347 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ Unit)))
private theorem fact361 : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit)) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ Unit)))
private theorem fact362 : ¬(CompactSpace (ℝ ⊕ Unit)) :=
  propLogic234 _ _ _ Shared03.fact152 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact363 : LocallyCompactSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact173 Shared00.fact96 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact364 : SigmaCompactSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact171 Shared00.fact103 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact365 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit)) :=
  propLogic99 _ _ _ Shared00.fact98 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (Unit)))
private theorem fact366 : TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit) :=
  propLogic235 _ _ _ Shared00.fact95 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact367 : ¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit)) :=
  have _h778 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h779 : Nonempty Unit := inferInstance
  propLogic107 _ _ _ _ _ Shared03.fact186 Shared00.fact106 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact368 : ¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact367 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact369 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit) :=
  propLogic31 _ _ _ fact319 Shared00.fact89 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (Unit)))
private theorem fact370 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit)) :=
  propLogic14 _ _ fact368 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ Unit)))
private theorem fact371 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit)) :=
  propLogic236 _ _ _ Shared03.fact180 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (Unit)))
private theorem fact372 : ¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder) := TopologyByExample.PolishSpaces.realLinePlusPoint_not_linearlyOrderable
private theorem fact373 : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact159 Shared00.fact80 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (Unit)))
private theorem fact374 : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact161 Shared00.fact91 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (Unit)))
private theorem fact375 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact165 Shared00.fact93 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact376 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact160 Shared00.fact90 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact377 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact189 Shared00.fact107 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (Unit)))
private theorem fact378 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact149 Shared00.fact84 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (Unit)))
private theorem fact379 : TopologicalSpace.SeparableSpace (ℝ ⊕ Unit) :=
  propLogic233 _ _ _ Shared03.fact182 Shared00.fact102 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (Unit)))
private theorem fact380 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h804 : Nonempty (ℕ → ℕ) := inferInstance
  have h806 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h806
  have _h805 : Nonempty (ℝ ⊕ Unit) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact381 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h809 : Nonempty (ℕ → ℕ) := inferInstance
  have h811 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h811
  have _h810 : Nonempty (ℝ ⊕ Unit) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact382 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic48 _ _ _ fact148 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact383 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact380 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact384 : T1Space (ℕ → ℕ) :=
  propLogic61 _ _ Shared02.fact75 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact385 : T1Space ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact384 fact350 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact386 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic54 _ _ _ fact351 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact387 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic28 _ _ _ fact385 fact386 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact388 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic54 _ _ _ fact353 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact389 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic54 _ _ _ fact354 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact390 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic54 _ _ _ fact355 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact391 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic48 _ _ _ fact157 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact392 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic48 _ _ _ fact159 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact393 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic54 _ _ _ fact358 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact394 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic61 _ _ Shared02.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact395 : TopologyByExample.HasCountableDispersionSet (ℕ → ℕ) :=
  propLogic2 _ _ fact394 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (ℕ → ℕ)))
private theorem fact396 : TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact395 fact359 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact397 : ¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact381 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact398 : ¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic7 _ _ fact380 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact399 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic48 _ _ _ fact164 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact400 : ¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic48 _ _ _ fact167 («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact401 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic48 _ _ _ fact169 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact402 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic54 _ _ _ fact365 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact403 : TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic80 _ _ _ fact366 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact404 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  have _h858 : Nonempty (ℕ → ℕ) := inferInstance
  have h860 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h860
  have _h859 : Nonempty (ℝ ⊕ Unit) := inferInstance
  propLogic81 _ _ _ fact148 fact348 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact405 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact404 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact406 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic1 _ _ _ fact180 fact369 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact407 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic14 _ _ fact405 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))))
private theorem fact408 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) :=
  propLogic51 _ _ _ fact184 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact409 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact177 fact378 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact410 : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic92 _ _ _ _ fact179 fact183 fact384 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
private theorem fact411 : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact410 fact373 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h877 : (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) → (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) → (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → ℕ) ⊕ (ℝ ⊕ Unit)
      intro h1 h2 h3 h4
      let : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h1
      let : TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h2
      let : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) := h3
      exact («conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := X) (h4 := h4) : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder)
    have h870 : ∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder := propLogic204 (TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) (LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) fact409 fact411 fact406 fact400 h877
    exact h870
private theorem fact413 : LindelofSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
private theorem fact414 : TopologyByExample.DimAtMostOneSpace (ℕ → ℕ) :=
  propLogic1 _ _ _ fact413 fact179 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (ℕ → ℕ)))
private theorem fact415 : TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact414 fact374 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact416 : TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact414 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℕ)))
private theorem fact417 : TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact416 fact375 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact418 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact419 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact418 fact376 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact420 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic61 _ _ Shared02.fact58 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact421 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact420 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact422 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact423 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact183 fact422 fact418 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact424 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact423 fact377 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact425 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) :=
  propLogic72 _ _ _ fact178 fact379 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ ⊕ Unit)))
private theorem fact426 : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogic179 _ _ _ Shared03.fact184 Shared03.fact178 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
private theorem fact427 : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogic7 _ _ fact426 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
private theorem fact428 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible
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
-- 0000000000000000000100000000000: sum(sum(comb-space, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(PreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact53, fact54, fact55, fact56, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact57, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact80, fact79, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact57) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact80) (dec_false fact79) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CombSpace) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact85, fact86⟩, realises23⟩
-- 0000000000000000000000100000000: sum(cantor-set, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ → ℝ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)))) := ⟨fact87, fact88, fact90, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact92, fact108, fact109, fact110, fact111, fact112, fact119, fact122, fact123, fact124, fact131, fact132, fact134, fact138, fact137, fact139, fact140, fact141, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((ℕ → Bool) ⊕ (ℕ → ℝ)) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact87) (dec_false fact88) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact92) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact119) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact131) (dec_false fact132) (dec_false fact134) (dec_false fact138) (dec_false fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℕ → ℝ)), inferInstance, ⟨fact143, fact145⟩, realises35⟩
-- 0000000000000000001000100000000: sum(real-power, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℕ → ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (ℕ → ℕ)))) := ⟨fact146, fact147, fact149, fact150, fact152, fact153, fact154, fact155, fact156, fact158, fact160, fact161, fact151, fact162, fact163, fact165, fact168, fact170, fact172, fact174, fact175, fact176, fact181, fact182, fact185, fact188, fact187, fact189, fact190, fact191, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((ℕ → ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  Core.mk_realises 4456448 (dec_false fact146) (dec_false fact147) (dec_false fact149) (dec_false fact150) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact161) (dec_false fact151) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact168) (dec_false fact170) (dec_true fact172) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true fact181) (dec_false fact182) (dec_false fact185) (dec_false fact188) (dec_false fact187) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4456448 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact193, fact194⟩, realises39⟩
-- 0000000000000000000100100000000: sum(sum(cantor-set, real-power), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)))) := ⟨fact195, fact196, fact197, fact198, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact199, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact222, fact221, fact223, fact224, fact225, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact199) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact222) (dec_false fact221) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ → ℝ)) ⊕ (Bool)), inferInstance, ⟨fact227, fact228⟩, realises40⟩
-- 0010000000000000000100100000000: sum(real-power, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (Bool)), @OrderTopology ((ℕ → ℝ) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (Bool)))) := ⟨fact229, fact230, fact231, fact232, fact234, fact235, fact236, fact237, fact238, fact240, fact242, fact243, fact233, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact258, fact257, fact259, fact260, fact261, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → ℝ) ⊕ (Bool)) = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  Core.mk_realises 4718596 (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact243) (dec_false fact233) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact258) (dec_false fact257) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718596 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (Bool)), inferInstance, ⟨fact263, fact264⟩, realises41⟩
-- 1110000000000100001011110000000: real-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (PreconnectedSpace (ℕ → ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℕ → ℝ)) ∧ (LocallyConnectedSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ℝ))) ∧ (¬(TotallySeparatedSpace (ℕ → ℝ))) ∧ (¬(ZeroDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℝ))) ∧ (¬(DiscreteTopology (ℕ → ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ))) ∧ (ContractibleSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℝ))) ∧ (¬(CompactSpace (ℕ → ℝ))) ∧ (¬(LocallyCompactSpace (ℕ → ℝ))) ∧ (¬(SigmaCompactSpace (ℕ → ℝ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℝ))) ∧ (¬(∃ o : LinearOrder (ℕ → ℝ), @OrderTopology (ℕ → ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ))) := ⟨fact265, fact266, fact27, fact268, fact269, fact94, fact96, fact98, fact100, fact239, fact241, fact106, fact4, fact270, fact271, fact16, fact19, fact21, fact24, fact25, fact272, fact274, fact130, fact273, fact276, fact277, fact136, fact45, fact44, fact43, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (ℕ → ℝ) = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  Core.mk_realises 15998983 (dec_true fact265) (dec_true fact266) (dec_true fact27) (dec_false fact268) (dec_false fact269) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact239) (dec_false fact241) (dec_false fact106) (dec_false fact4) (dec_true fact270) (dec_false fact271) (dec_false fact16) (dec_false fact19) (dec_false fact21) (dec_true fact24) (dec_false fact25) (dec_true fact272) (dec_true fact274) (dec_true fact130) (dec_true fact273) (dec_false fact276) (dec_false fact277) (dec_false fact136) (dec_false fact45) (dec_false fact44) (dec_false fact43) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15998983 : Nat).testBit i.val) :=
  ⟨(ℕ → ℝ), inferInstance, ⟨fact50, fact30⟩, realises48⟩
-- 1110000000000011110011100000111: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (PreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyConnectedSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(DiscreteTopology TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane)) ∧ (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (CompactSpace TopologyByExample.RealProjectivePlane) ∧ (LocallyCompactSpace TopologyByExample.RealProjectivePlane) ∧ (SigmaCompactSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane) := ⟨Shared00.fact119, Shared00.fact118, fact278, fact279, fact280, Shared00.fact145, Shared00.fact139, Shared00.fact146, Shared00.fact148, Shared00.fact143, Shared00.fact127, Shared00.fact140, Shared00.fact128, Shared00.fact120, Shared00.fact130, Shared00.fact108, Shared00.fact134, Shared00.fact137, Shared00.fact138, fact281, Shared00.fact131, Shared00.fact113, fact282, fact283, Shared00.fact142, Shared00.fact132, Shared00.fact129, Shared00.fact125, Shared00.fact121, Shared00.fact124, Shared00.fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  Core.mk_realises 1886633991 (dec_true Shared00.fact119) (dec_true Shared00.fact118) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false Shared00.fact145) (dec_false Shared00.fact139) (dec_false Shared00.fact146) (dec_false Shared00.fact148) (dec_false Shared00.fact143) (dec_false Shared00.fact127) (dec_false Shared00.fact140) (dec_false Shared00.fact128) (dec_false Shared00.fact120) (dec_true Shared00.fact130) (dec_true Shared00.fact108) (dec_true Shared00.fact134) (dec_true Shared00.fact137) (dec_false Shared00.fact138) (dec_false fact281) (dec_true Shared00.fact131) (dec_true Shared00.fact113) (dec_true fact282) (dec_false fact283) (dec_false Shared00.fact142) (dec_false Shared00.fact132) (dec_false Shared00.fact129) (dec_false Shared00.fact125) (dec_true Shared00.fact121) (dec_true Shared00.fact124) (dec_true Shared00.fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1886633991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared00.fact115, Shared00.fact144⟩, realises95⟩
-- 0000000000001000110000100001111: sum(sum(circle, cantor-set), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ))) := ⟨fact284, fact285, fact287, fact288, fact292, fact291, fact293, fact294, fact295, fact296, fact297, fact298, fact302, fact303, fact304, fact305, fact310, fact312, fact313, fact315, fact316, fact317, fact320, fact321, fact322, fact327, fact326, fact330, fact333, fact336, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)) = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  Core.mk_realises 2017660928 (dec_false fact284) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact292) (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact310) (dec_true fact312) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact327) (dec_false fact326) (dec_true fact330) (dec_true fact333) (dec_true fact336) (dec_true fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2017660928 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℝ)), inferInstance, ⟨fact343, fact345⟩, realises143⟩
-- 0010000000001000110100100011111: real-line-plus-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(PreconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ Unit))) ∧ (LocallyConnectedSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ Unit))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ Unit))) ∧ (¬(DiscreteTopology (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ Unit)) ∧ (¬(ContractibleSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ Unit))) ∧ (¬(CompactSpace (ℝ ⊕ Unit))) ∧ (LocallyCompactSpace (ℝ ⊕ Unit)) ∧ (SigmaCompactSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ Unit)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ Unit))) ∧ (¬(∃ o : LinearOrder (ℝ ⊕ Unit), @OrderTopology (ℝ ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ Unit)) := ⟨fact346, fact347, fact348, fact349, fact352, fact351, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (ℝ ⊕ Unit) = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  Core.mk_realises 2085294084 (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact352) (dec_false fact351) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294084 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ Unit), inferInstance, ⟨fact378, fact379⟩, realises158⟩
-- 0000000000001000000100100111111: sum(baire-space, real-line-plus-point)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit))) := ⟨fact380, fact381, fact382, fact383, fact387, fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact412, fact411, fact415, fact417, fact419, fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)) = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  Core.mk_realises 2118651904 (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact387) (dec_false fact386) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_true fact412) (dec_true fact411) (dec_true fact415) (dec_true fact417) (dec_true fact419) (dec_true fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118651904 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ ⊕ Unit)), inferInstance, ⟨fact409, fact425⟩, realises178⟩
-- 1110000000001100110011110111111: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (PreconnectedSpace ℝ) ∧ (TopologyByExample.PathPreconnectedSpace ℝ) ∧ (LocallyConnectedSpace ℝ) ∧ (¬(TopologyByExample.BiconnectedSpace ℝ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℝ)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ)) ∧ (¬(TotallyDisconnectedSpace ℝ)) ∧ (¬(TotallySeparatedSpace ℝ)) ∧ (¬(ZeroDimensionalSpace ℝ)) ∧ (¬(TopologyByExample.ScatteredSpace ℝ)) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(TopologyByExample.PunctiformSpace ℝ)) ∧ (TopologyByExample.HasCountableDispersionSet ℝ) ∧ (ContractibleSpace ℝ) ∧ (¬(TopologyByExample.FixedPointProperty ℝ)) ∧ (¬(CompactSpace ℝ)) ∧ (LocallyCompactSpace ℝ) ∧ (SigmaCompactSpace ℝ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℝ)) ∧ (¬(TopologyByExample.HasIsolatedPoint ℝ)) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (¬(TopologyByExample.RigidSpace ℝ)) ∧ (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℝ) ∧ (TopologyByExample.DimAtMostOneSpace ℝ) ∧ (TopologyByExample.FiniteDimensionalSpace ℝ) ∧ (TopologyByExample.CountableDimensionalSpace ℝ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ) := ⟨Shared03.fact158, Shared03.fact157, Shared03.fact175, fact426, fact427, Shared03.fact187, Shared03.fact186, Shared03.fact188, Shared03.fact190, Shared03.fact181, Shared03.fact164, Shared03.fact178, Shared03.fact166, fact428, Shared03.fact162, Shared03.fact152, Shared03.fact173, Shared03.fact171, Shared03.fact177, Shared03.fact168, Shared03.fact167, Shared03.fact151, fact319, Shared03.fact147, Shared03.fact180, Shared03.fact153, Shared03.fact159, Shared03.fact161, Shared03.fact165, Shared03.fact160, Shared03.fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow (ℝ) = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  Core.mk_realises 2129866759 (dec_true Shared03.fact158) (dec_true Shared03.fact157) (dec_true Shared03.fact175) (dec_false fact426) (dec_false fact427) (dec_false Shared03.fact187) (dec_false Shared03.fact186) (dec_false Shared03.fact188) (dec_false Shared03.fact190) (dec_false Shared03.fact181) (dec_false Shared03.fact164) (dec_false Shared03.fact178) (dec_true Shared03.fact166) (dec_true fact428) (dec_false Shared03.fact162) (dec_false Shared03.fact152) (dec_true Shared03.fact173) (dec_true Shared03.fact171) (dec_false Shared03.fact177) (dec_false Shared03.fact168) (dec_true Shared03.fact167) (dec_true Shared03.fact151) (dec_true fact319) (dec_true Shared03.fact147) (dec_false Shared03.fact180) (dec_true Shared03.fact153) (dec_true Shared03.fact159) (dec_true Shared03.fact161) (dec_true Shared03.fact165) (dec_true Shared03.fact160) (dec_true Shared03.fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129866759 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, ⟨Shared03.fact149, Shared03.fact182⟩, realises184⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
