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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.MetricFan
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
import TopologyByExample.Theorems.CompactHausdorffProperties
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
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)
private noncomputable abbrev sp1 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)
private noncomputable abbrev sp2 := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)
private noncomputable abbrev sp3 := (TopologyByExample.CompactCubes) ⊕ (Bool)
private noncomputable abbrev sp4 := (TopologyByExample.CompactCubes) ⊕ (ℕ)
private theorem fact0 : ¬(PreconnectedSpace (sp2)) :=
  have h3 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h3
  have _h2 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := inferInstance
  have h5 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h5
  have _h4 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h5
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h9 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h9
  have _h8 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := inferInstance
  have h11 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h11
  have _h10 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h11
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic42 _ _ _ Shared01.fact10 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact3 : ¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic55 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic47 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic47 _ _ _ fact6 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact32 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact11 : ¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact33 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic47 _ _ _ fact11 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact13 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact36 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact14 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic47 _ _ _ fact13 («conditional_rule.sum-totally-separated» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact15 : ¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact38 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact16 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ fact15 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic55 _ _ _ fact17 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic47 _ _ _ fact18 («conditional_rule.sum-scattered» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact20 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic45 _ _ Shared01.fact9 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact21 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic55 _ _ _ fact20 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact22 : ¬(DiscreteTopology (sp2)) :=
  propLogic47 _ _ _ fact21 («conditional_rule.sum-discrete» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact23 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact29 («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact24 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic47 _ _ _ fact23 («conditional_rule.sum-punctiform» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact25 : ¬(ContractibleSpace (sp2)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact26 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact27 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic50 _ _ Shared01.fact4 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact28 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic55 _ _ _ fact27 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact29 : ¬(CompactSpace (sp2)) :=
  propLogic47 _ _ _ fact28 («conditional_rule.sum-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact31 : ¬(WeaklyLocallyCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic55 _ _ _ fact30 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact32 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic47 _ _ _ fact31 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact33 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic24 _ _ fact32 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact34 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic51 _ _ Shared01.fact4 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact35 : ¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic55 _ _ _ fact34 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact36 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic47 _ _ _ fact35 («conditional_rule.sum-sigma-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact37 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic43 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact38 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic68 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact39 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h89 : Nonempty (ℕ → ℕ) := inferInstance
  let : Nonempty (ℕ → ℕ) := h89
  have _h88 : Nonempty ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) := inferInstance
  have h91 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h91
  have _h90 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h91
    exact (inferInstance))
  propLogic69 _ _ _ fact3 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact40 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic24 _ _ fact39 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact41 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact13 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact42 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic79 _ _ _ fact41 Shared03.fact35 («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact43 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic56 _ _ _ _ Shared01.fact4 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact44 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic57 _ _ fact43 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact45 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic54 _ _ _ fact44 Shared03.fact18 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact46 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic99 _ _ _ _ _ _ _ _ _ _ fact41 Shared03.fact35 fact43 Shared03.fact24 Shared03.fact9 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ fact42 Shared03.fact73 fact45 Shared03.fact44 fact46 («conditional_rule.sum-crowded-discrete-symmetry» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic24 _ _ fact40 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact49 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic63 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact50 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact39 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
private theorem fact51 : SecondCountableTopology ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic79 _ _ _ fact50 Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact52 : SecondCountableTopology (sp2) :=
  propLogic64 _ _ _ fact51 Shared03.fact72 («conditional_rule.sum-second-countable» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact53 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact15 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact54 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic47 _ _ _ fact53 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h124 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h113 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact52 fact54 h124
  exact h113
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact12 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact57 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic47 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact58 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) :=
  propLogic48 _ _ _ Shared03.fact11 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact59 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic47 _ _ _ fact58 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact60 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact33 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact61 : TopologyByExample.CountableDimensionalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (ℕ → ℕ)))
private theorem fact62 : TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic79 _ _ _ fact61 Shared03.fact10 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact63 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic64 _ _ _ fact62 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact64 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact24 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact65 : PerfectlyNormalSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℕ)))
private theorem fact66 : CompletelyNormalSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℕ)))
private theorem fact67 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ) :=
  propLogic12 _ _ _ _ fact50 fact66 fact61 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℕ)))
private theorem fact68 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic79 _ _ _ fact67 Shared03.fact37 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact69 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic64 _ _ _ fact68 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic44 _ _ Shared01.fact5 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact71 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) :=
  propLogic79 _ _ _ fact70 Shared03.fact0 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact72 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic64 _ _ _ fact71 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact73 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic64 _ _ _ fact42 Shared03.fact73 («conditional_rule.sum-separable» (X := ((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes))) (Y := (Bool)))
private theorem fact74 : ¬(PreconnectedSpace (sp0)) :=
  have _h162 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h163 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact6 («conditional_rule.product-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact75 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h166 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h167 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact7 («conditional_rule.product-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact76 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h170 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h171 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact13 («conditional_rule.product-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact77 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic101 _ _ _ Shared02.fact70 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact78 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact79 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h178 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h179 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact32 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact80 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h182 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h183 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact33 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact81 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h186 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h187 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact36 («conditional_rule.product-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact82 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h190 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h191 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact38 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact83 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h194 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h195 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic48 _ _ _ Shared03.fact34 («conditional_rule.product-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact84 : ¬(DiscreteTopology (sp0)) :=
  have _h198 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic85 _ _ Shared02.fact59 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact85 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h201 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h202 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic49 _ _ _ Shared03.fact29 («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact86 : SigmaCompactSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact69 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact87 : RegularSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact65 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact88 : T1Space (sp0) :=
  propLogic14 _ _ _ Shared02.fact72 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact89 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h212 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h213 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic49 _ _ _ Shared03.fact12 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact90 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic113 _ _ _ _ _ fact86 fact87 fact88 fact89 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact91 : ¬(ContractibleSpace (sp0)) :=
  propLogic48 _ _ _ Shared03.fact8 («conditional_rule.product-contractible» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact92 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic49 _ _ _ Shared03.fact16 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact93 : ¬(CompactSpace (sp0)) :=
  have _h221 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h222 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic55 _ _ _ Shared02.fact50 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact94 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have _h226 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h227 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic55 _ _ _ Shared02.fact49 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact95 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact94 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact96 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared02.fact64 Shared03.fact28 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact97 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic48 _ _ _ Shared03.fact18 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact98 : T2Space (sp0) :=
  propLogic14 _ _ _ Shared02.fact71 Shared03.fact25 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic114 _ _ _ _ fact98 fact95 fact96 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact101 : SecondCountableTopology (sp0) :=
  propLogic14 _ _ _ Shared02.fact67 Shared03.fact19 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact52 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact103 : BaireSpace (sp0) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic115 _ _ _ _ _ _ fact86 fact101 fact98 fact103 fact95 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact106 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h251 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h252 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic49 _ _ _ Shared03.fact30 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact107 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h255 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h256 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic111 _ _ _ _ _ Shared03.fact2 Shared03.fact21 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact108 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h259 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h260 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic49 _ _ _ Shared03.fact15 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact109 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h263 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h264 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic49 _ _ _ Shared03.fact11 («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact110 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact56 Shared03.fact10 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact111 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact51 Shared03.fact3 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact112 : PerfectlyNormalSpace (sp0) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp0)))
private theorem fact113 : CompletelyNormalSpace (sp0) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp0)))
private theorem fact114 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic12 _ _ _ _ fact101 fact113 fact110 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp0)))
private theorem fact115 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic14 _ _ _ Shared02.fact68 Shared03.fact35 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact116 : ¬(PreconnectedSpace (sp1)) :=
  have _h279 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h280 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact117 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h283 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h284 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact118 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact13 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact119 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact116 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact120 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic48 _ _ _ Shared03.fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact121 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact122 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact32 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact123 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact33 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact124 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact36 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact125 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact38 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact126 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact127 : ¬(DiscreteTopology (sp1)) :=
  propLogic48 _ _ _ Shared03.fact14 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact128 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact29 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact129 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact117 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact130 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact131 : ¬(CompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact50 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact132 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact49 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact133 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic24 _ _ fact132 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact134 : SigmaCompactSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact69 Shared03.fact26 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact135 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact28 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact136 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic116 _ _ _ Shared02.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact137 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h325 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h326 : Nonempty TopologyByExample.CompactCubes := inferInstance
  propLogic109 _ _ _ _ _ Shared02.fact73 Shared03.fact33 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact138 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact137 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact139 : SecondCountableTopology (sp1) :=
  propLogic79 _ _ _ Shared02.fact67 Shared03.fact19 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact140 : T2Space (sp1) :=
  propLogic79 _ _ _ Shared02.fact71 Shared03.fact25 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact141 : BaireSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact48 Shared03.fact1 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact142 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic115 _ _ _ _ _ _ fact134 fact139 fact140 fact141 fact133 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact143 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact138 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact144 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic49 _ _ _ Shared03.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact145 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic48 _ _ _ Shared03.fact15 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h345 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h342 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact139 fact145 h345
  exact h342
private theorem fact147 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact12 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact148 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ Shared03.fact11 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact149 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact56 Shared03.fact10 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact150 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact74 Shared03.fact37 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact52 Shared03.fact0 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact152 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact68 Shared03.fact35 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CompactCubes)))
private theorem fact153 : ¬(PreconnectedSpace (sp4)) :=
  have _h359 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h361 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h361
  have _h360 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h361
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact154 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h364 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h366 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h366
  have _h365 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h366
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact155 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact13 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact156 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic24 _ _ fact153 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact157 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic47 _ _ _ Shared03.fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact158 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact159 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact32 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact160 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact33 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact161 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact36 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact38 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact163 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact164 : ¬(DiscreteTopology (sp4)) :=
  propLogic47 _ _ _ Shared03.fact14 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact165 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact29 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact166 : ¬(ContractibleSpace (sp4)) :=
  propLogic24 _ _ fact154 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact167 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact168 : ¬(CompactSpace (sp4)) :=
  propLogic43 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact169 : RegularSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact22 Shared01.fact27 («conditional_rule.sum-regular» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact170 : WeaklyLocallyCompactSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact23 Shared01.fact28 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact171 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ fact169 fact170 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp4)))
private theorem fact172 : SigmaCompactSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact26 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact173 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact28 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact174 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact175 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h409 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h411 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h411
  have _h410 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h411
    exact (inferInstance))
  propLogic69 _ _ _ Shared03.fact13 Shared01.fact30 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact176 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic24 _ _ fact175 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact177 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ Shared03.fact35 Shared01.fact13 Shared03.fact18 Shared01.fact2 Shared03.fact9 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact178 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic24 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact179 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic86 _ _ _ Shared03.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact180 : SecondCountableTopology (sp4) :=
  propLogic64 _ _ _ Shared03.fact19 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact181 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic47 _ _ _ Shared03.fact15 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h426 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h421 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact180 fact181 h426
  exact h421
private theorem fact183 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact12 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact184 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic47 _ _ _ Shared03.fact11 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact185 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact10 Shared01.fact17 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact186 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact37 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact187 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact0 Shared01.fact5 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact188 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact35 Shared01.fact13 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact189 : ¬(PreconnectedSpace (sp3)) :=
  have _h440 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h442 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h442
  have _h441 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h442
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h445 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h447 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h447
  have _h446 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h447
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact191 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact13 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic24 _ _ fact189 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact193 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic55 _ _ _ Shared03.fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact32 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact196 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact33 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact197 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact36 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact198 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact38 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact200 : ¬(DiscreteTopology (sp3)) :=
  propLogic55 _ _ _ Shared03.fact14 («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact29 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact202 : ¬(ContractibleSpace (sp3)) :=
  propLogic24 _ _ fact190 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact203 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact189 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact204 : CompactSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact2 Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact205 : RegularSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact22 Shared03.fact70 («conditional_rule.sum-regular» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact206 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact23 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact207 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact205 fact206 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact208 : SigmaCompactSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact26 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact209 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact28 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact210 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h490 : Nonempty TopologyByExample.CompactCubes := inferInstance
  have h492 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h492
  have _h491 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h492
    exact (inferInstance))
  propLogic81 _ _ _ Shared03.fact13 Shared03.fact66 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact212 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic24 _ _ fact211 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared03.fact35 Shared03.fact73 Shared03.fact18 Shared03.fact44 Shared03.fact9 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic24 _ _ fact212 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact215 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic82 _ _ _ Shared03.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact216 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic108 _ _ _ _ _ Shared03.fact2 Shared03.fact43 Shared03.fact21 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic55 _ _ _ Shared03.fact15 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact218 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact12 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact219 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic55 _ _ _ Shared03.fact11 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact220 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact10 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact221 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact37 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact222 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact0 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact223 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact35 Shared03.fact73 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (Bool)))
private theorem fact224 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic50 _ _ Shared03.fact50 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact225 : ¬(PreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h521 : Nonempty (ℕ → Bool) := inferInstance
  have h523 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h523
  have _h522 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h523
    exact (inferInstance))
  propLogic55 _ _ _ fact224 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact226 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic50 _ _ Shared03.fact51 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem fact227 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h528 : Nonempty (ℕ → Bool) := inferInstance
  have h530 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h530
  have _h529 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h530
    exact (inferInstance))
  propLogic55 _ _ _ fact226 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact228 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact229 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h535 : Nonempty (ℕ → Bool) := inferInstance
  have h537 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h537
  have _h536 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h537
    exact (inferInstance))
  propLogic55 _ _ _ fact228 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact230 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact231 : ¬(Subsingleton (ℕ → Bool)) :=
  propLogic7 _ _ fact230 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → Bool)))
private theorem fact232 : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic101 _ _ _ fact231 Shared01.fact9 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact233 : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact234 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact78 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
private theorem fact235 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact234 Shared01.fact43 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact236 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact237 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact236 Shared01.fact36 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact238 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact80 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact239 : TotallySeparatedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact238 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact240 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact241 : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact240 Shared01.fact33 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact242 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact243 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ))) :=
  have _h566 : Nonempty (ℕ → Bool) := inferInstance
  have h568 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h568
  have _h567 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h568
    exact (inferInstance))
  propLogic55 _ _ _ fact242 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact244 : ¬(DiscreteTopology ((ℕ → Bool) × (ℕ))) :=
  have h572 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h572
  have _h571 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h572
    exact (inferInstance))
  propLogic85 _ _ fact230 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact245 : TopologyByExample.PunctiformSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact69 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (Bool)))
private theorem fact246 : TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact245 Shared01.fact37 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact247 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact248 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact249 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h581 : Nonempty (ℕ → Bool) := inferInstance
  have h583 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h583
  have _h582 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h583
    exact (inferInstance))
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ _ _ fact248 Shared01.fact6 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact250 : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogic24 _ _ fact226 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → Bool)))
private theorem fact251 : ¬(ContractibleSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic55 _ _ _ fact250 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact252 : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogic76 _ _ _ _ Shared03.fact59 («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem fact253 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ))) :=
  propLogic82 _ _ _ fact252 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact254 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h594 : Nonempty (ℕ → Bool) := inferInstance
  have h596 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h596
  have _h595 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h596
    exact (inferInstance))
  propLogic48 _ _ _ Shared01.fact4 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact255 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact256 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact257 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact255 fact256 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact258 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact257 Shared01.fact29 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact259 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact260 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact259 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact261 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact76 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact263 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact264 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact265 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact261 fact263 fact259 fact264 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic54 _ _ _ fact265 Shared01.fact31 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact267 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact268 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact267 fact230 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact269 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic55 _ _ _ fact268 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact270 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact267 Shared01.fact26 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact271 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact272 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact271 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact273 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact274 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact275 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact276 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h640 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ _ _ _ _ fact273 fact240 fact274 fact275 fact268 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact277 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic103 _ _ _ _ _ fact276 Shared01.fact2 («conditional_rule.product-discrete-cdh» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact278 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact264 Shared01.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact279 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic77 _ _ _ _ _ _ _ fact273 fact240 fact274 fact275 fact268 fact230 (fun _ _ _ _ h5 _ ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact280 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ))) :=
  have _h648 : Nonempty (ℕ → Bool) := inferInstance
  have h650 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h650
  have _h649 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h650
    exact (inferInstance))
  propLogic82 _ _ _ fact279 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact281 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact274 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact282 : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact275 Shared01.fact42 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h657 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * - 
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h652 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic75 (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) fact241 fact281 fact282 h657
    exact h652
private theorem fact284 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic75 _ _ _ _ fact241 fact281 fact282 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact285 : LindelofSpace ℕ :=
  propLogic0 _ _ Shared01.fact6 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
private theorem fact286 : LindelofSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic117 _ _ _ _ _ fact273 fact285 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact287 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic1 _ _ _ fact286 fact241 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact288 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact289 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact290 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact289 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact291 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h675 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h674 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact291 h675
    exact h674
private theorem fact293 : CompletelyNormalSpace ((ℕ → Bool) × (ℕ)) :=
  have h677 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h677
  have _h676 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h677
    exact (inferInstance))
  propLogic90 _ _ _ Shared01.fact2 fact292 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact294 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic12 _ _ _ _ fact281 fact293 fact290 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))))
private theorem fact295 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact262 Shared01.fact5 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact296 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact297 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic14 _ _ _ fact296 Shared01.fact13 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact298 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact22 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact299 : T1Space (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact42 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact300 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact298 fact299 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact301 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic118 _ _ Shared01.fact4 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact302 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic37 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact303 : Countable (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact6 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact304 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact303 fact299 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
private theorem fact305 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact306 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogic119 _ _ _ fact304 fact305 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact307 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic36 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact308 : CompactSpace (OnePoint (ℕ)) :=
  propLogic120 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact309 : T2Space (OnePoint (ℕ)) :=
  propLogic121 _ _ _ Shared01.fact41 Shared01.fact28 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact310 : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogic122 _ _ _ _ fact308 fact309 fact305 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem fact311 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogic7 _ _ fact310 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem fact312 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic123 _ _ _ Shared01.fact33 Shared01.fact28 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact313 : T0Space (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact34 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
private theorem fact314 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic26 _ _ _ fact312 fact313 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
private theorem fact315 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
private theorem fact316 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic124 _ _ _ _ _ _ _ _ Shared01.fact21 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact317 : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogic24 _ _ fact306 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact318 : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem fact319 : RegularSpace (OnePoint (ℕ)) :=
  propLogic125 _ _ _ _ Shared01.fact41 Shared01.fact28 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact320 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact321 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact319 fact320 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
private theorem fact322 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
private theorem fact323 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic126 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact324 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic25 _ _ _ fact298 fact305 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic36 _ _ _ fact298 fact301 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogic24 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h748 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h747 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic127 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) Shared01.fact6 Shared01.fact2 h748
    exact h747
private theorem fact328 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ Shared01.fact14 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h751 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h746 : FirstCountableTopology (OnePoint (ℕ)) := propLogic26 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact327 fact328 h751
    exact h746
private theorem fact330 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact303 fact329 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact331 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogic128 _ _ _ _ fact330 fact298 fact301 (fun _ _ _ ↦ «conditional_rule.scattered-second-countable-cdh-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact332 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogic24 _ _ fact326 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (OnePoint (ℕ))))
private theorem fact333 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic129 _ _ _ _ fact298 fact299 fact301 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact334 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic130 _ _ _ _ _ _ _ _ Shared01.fact2 Shared01.fact6 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact335 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (OnePoint (ℕ))))
private theorem fact336 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (OnePoint (ℕ))))
private theorem fact337 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic131 _ _ _ _ _ _ _ _ Shared01.fact17 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact338 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic132 _ _ _ _ Shared01.fact8 Shared01.fact41 Shared01.fact28 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact339 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic12 _ _ _ _ fact330 fact338 fact337 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (OnePoint (ℕ))))
private theorem fact340 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic133 _ _ _ _ Shared01.fact41 Shared01.fact28 Shared01.fact25 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact341 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic134 _ _ _ _ _ fact308 fact309 fact340 fact298 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact342 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic20 _ _ _ fact341 fact328 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact343 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact342 fact320 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
private theorem fact344 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic98 _ _ Shared01.fact13 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact345 : ¬(TopologyByExample.BiconnectedSpace ℕ) :=
  propLogic24 _ _ Shared01.fact10 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ)))
private theorem fact346 : ¬(TopologyByExample.HasDispersionPoint ℕ) :=
  propLogic129 _ _ _ _ Shared01.fact32 Shared01.fact22 Shared01.fact4 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (ℕ)))
-- 0000000000000000000100000000011: sum(sum(baire-space, compact-cubes), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(PreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(CompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), @OrderTopology (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool))) := ⟨fact0, fact1, fact4, fact5, fact8, fact10, fact12, fact14, fact16, fact19, fact22, fact24, fact7, fact25, fact26, fact29, fact33, fact36, fact37, fact38, fact39, fact40, fact47, fact48, fact49, fact55, fact54, fact57, fact59, fact63, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow (((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)) = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  Core.mk_realises 1611137024 (dec_false fact0) (dec_false fact1) (dec_false fact4) (dec_false fact5) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact19) (dec_false fact22) (dec_false fact24) (dec_false fact7) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact33) (dec_false fact36) (dec_false fact37) (dec_true fact38) (dec_false fact39) (dec_false fact40) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact55) (dec_false fact54) (dec_false fact57) (dec_false fact59) (dec_true fact63) (dec_true fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137024 : Nat).testBit i.val) :=
  ⟨(((ℕ → ℕ) ⊕ (TopologyByExample.CompactCubes)) ⊕ (Bool)), inferInstance, ⟨fact72, fact73⟩, realises6⟩
-- 0000000000000000010000000000011: product(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes))) := ⟨fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact90, fact91, fact92, fact93, fact95, fact86, fact96, fact97, fact99, fact100, fact104, fact105, fact106, fact107, fact108, fact89, fact109, fact110, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)) = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  Core.mk_realises 1610743808 (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact95) (dec_true fact86) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact89) (dec_false fact109) (dec_true fact110) (dec_true fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CompactCubes)), inferInstance, ⟨fact102, fact115⟩, realises13⟩
-- 0000000000000000010100000000011: sum(metric-fan, compact-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes))) := ⟨fact116, fact117, fact118, fact119, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact120, fact129, fact130, fact131, fact133, fact134, fact135, fact136, fact137, fact138, fact142, fact143, fact144, fact146, fact145, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)) = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  Core.mk_realises 1611268096 (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact120) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact146) (dec_false fact145) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_true fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.CompactCubes)), inferInstance, ⟨fact151, fact152⟩, realises17⟩
-- 0000000000000000110100000000011: sum(compact-cubes, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) := ⟨fact153, fact154, fact155, fact156, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact157, fact166, fact167, fact168, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact182, fact181, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (ℕ)) = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  Core.mk_realises 1611333632 (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact157) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact171) (dec_true fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact182) (dec_false fact181) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_true fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (ℕ)), inferInstance, ⟨fact187, fact188⟩, realises23⟩
-- 0000000000000001110100000000011: sum(compact-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (Bool))) := ⟨fact189, fact190, fact191, fact192, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact193, fact202, fact203, fact204, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (Bool)) = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  Core.mk_realises 1611366400 (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact193) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_true fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611366400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (Bool)), inferInstance, ⟨fact222, fact223⟩, realises31⟩
-- 0000011110011000110011110111111: product(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) := ⟨fact225, fact227, fact229, fact232, fact233, fact235, fact237, fact239, fact241, fact243, fact244, fact246, fact249, fact251, fact253, fact254, fact258, fact260, fact266, fact269, fact270, fact272, fact277, fact278, fact280, fact283, fact284, fact287, fact288, fact290, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((ℕ → Bool) × (ℕ)) = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  Core.mk_realises 2129861088 (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_false fact232) (dec_false fact233) (dec_true fact235) (dec_true fact237) (dec_true fact239) (dec_true fact241) (dec_false fact243) (dec_false fact244) (dec_true fact246) (dec_true fact249) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_true fact258) (dec_true fact260) (dec_false fact266) (dec_false fact269) (dec_true fact270) (dec_true fact272) (dec_true fact277) (dec_true fact278) (dec_false fact280) (dec_true fact283) (dec_true fact284) (dec_true fact287) (dec_true fact288) (dec_true fact290) (dec_true fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (ℕ)), inferInstance, ⟨fact295, fact297⟩, realises54⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact302, fact306, fact307, fact310, fact311, fact304, fact300, fact314, fact312, fact298, fact301, fact315, fact316, fact317, fact318, fact308, fact321, fact322, fact323, fact324, fact325, fact326, fact331, fact332, fact333, fact327, fact334, fact335, fact336, fact337, fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact302) (dec_false fact306) (dec_false fact307) (dec_false fact310) (dec_false fact311) (dec_true fact304) (dec_true fact300) (dec_true fact314) (dec_true fact312) (dec_true fact298) (dec_false fact301) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_true fact308) (dec_true fact321) (dec_true fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact327) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_true fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact343, fact344⟩, realises60⟩
-- 0010011111111000110111110111111: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(PreconnectedSpace ℕ)) ∧ (¬(TopologyByExample.PathPreconnectedSpace ℕ)) ∧ (LocallyConnectedSpace ℕ) ∧ (¬(TopologyByExample.BiconnectedSpace ℕ)) ∧ (¬(TopologyByExample.HasDispersionPoint ℕ)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ℕ) ∧ (TotallyDisconnectedSpace ℕ) ∧ (TotallySeparatedSpace ℕ) ∧ (ZeroDimensionalSpace ℕ) ∧ (TopologyByExample.ScatteredSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (TopologyByExample.PunctiformSpace ℕ) ∧ (TopologyByExample.HasCountableDispersionSet ℕ) ∧ (¬(ContractibleSpace ℕ)) ∧ (¬(TopologyByExample.FixedPointProperty ℕ)) ∧ (¬(CompactSpace ℕ)) ∧ (LocallyCompactSpace ℕ) ∧ (SigmaCompactSpace ℕ) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ℕ)) ∧ (TopologyByExample.HasIsolatedPoint ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (¬(TopologyByExample.RigidSpace ℕ)) ∧ (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ℕ) ∧ (TopologyByExample.DimAtMostOneSpace ℕ) ∧ (TopologyByExample.FiniteDimensionalSpace ℕ) ∧ (TopologyByExample.CountableDimensionalSpace ℕ) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ) := ⟨Shared01.fact10, Shared01.fact11, Shared01.fact30, fact345, fact346, Shared01.fact43, Shared01.fact36, Shared01.fact35, Shared01.fact33, Shared01.fact22, Shared01.fact2, Shared01.fact37, Shared01.fact21, Shared01.fact12, Shared01.fact20, Shared01.fact4, Shared01.fact29, Shared01.fact40, Shared01.fact31, Shared01.fact23, Shared01.fact26, Shared01.fact1, Shared01.fact15, Shared01.fact0, Shared01.fact38, Shared01.fact7, Shared01.fact16, Shared01.fact18, Shared01.fact19, Shared01.fact17, Shared01.fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow (ℕ) = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  Core.mk_realises 2130386916 (dec_false Shared01.fact10) (dec_false Shared01.fact11) (dec_true Shared01.fact30) (dec_false fact345) (dec_false fact346) (dec_true Shared01.fact43) (dec_true Shared01.fact36) (dec_true Shared01.fact35) (dec_true Shared01.fact33) (dec_true Shared01.fact22) (dec_true Shared01.fact2) (dec_true Shared01.fact37) (dec_true Shared01.fact21) (dec_false Shared01.fact12) (dec_false Shared01.fact20) (dec_false Shared01.fact4) (dec_true Shared01.fact29) (dec_true Shared01.fact40) (dec_false Shared01.fact31) (dec_true Shared01.fact23) (dec_true Shared01.fact26) (dec_true Shared01.fact1) (dec_true Shared01.fact15) (dec_true Shared01.fact0) (dec_false Shared01.fact38) (dec_true Shared01.fact7) (dec_true Shared01.fact16) (dec_true Shared01.fact18) (dec_true Shared01.fact19) (dec_true Shared01.fact17) (dec_true Shared01.fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2130386916 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, ⟨Shared01.fact5, Shared01.fact13⟩, realises96⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
