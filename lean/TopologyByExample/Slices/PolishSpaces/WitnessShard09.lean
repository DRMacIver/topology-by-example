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
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
import TopologyByExample.Theorems.PolishSpacesCore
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp1 := (TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp3 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp4 := (Unit) ⊕ (TopologyByExample.RigidRealPower)
private noncomputable abbrev sp5 := (TopologyByExample.RigidDendrite) ⊕ (Unit)
private noncomputable abbrev sp6 := (Circle) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp7 := (Unit) ⊕ (TopologyByExample.RigidSquare)
private theorem fact0 : ¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h3 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h3
  have h4 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h4
  have _h2 : Nonempty (ℝ × ℝ) := inferInstance
  have _h5 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h9 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h9
  have h10 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h10
  have _h8 : Nonempty (ℝ × ℝ) := inferInstance
  have _h11 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact2 : ¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact3 : ¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ Shared02.fact389 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact4 : ¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact5 : ¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact6 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ Shared02.fact423 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact7 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic36 _ _ _ Shared01.fact144 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic49 _ _ _ Shared01.fact136 Shared02.fact43 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact9 : ¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  have h29 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h29
  have h30 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h30
  have _h28 : Nonempty (ℝ × ℝ) := inferInstance
  have _h31 : Nonempty (ℕ → ℕ) := inferInstance
  propLogic196 _ _ _ Shared01.fact142 Shared02.fact44 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact9 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact11 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic14 _ _ fact10 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ × ℝ) ⊕ (ℕ → ℕ))))
private theorem fact12 : ¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) :=
  propLogic33 _ _ _ Shared02.fact47 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := by
  have h40 : (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) → (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := by
    clear * - 
    let X : Type _ := (ℝ × ℝ) ⊕ (ℕ → ℕ)
    intro h1 h2
    let : SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))
  have h39 : ¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ))) (∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ))) Shared02.fact402 Shared02.fact385 h40
  exact h39
private theorem fact14 : ¬(PreconnectedSpace (sp1)) :=
  have _h42 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h43 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact15 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h46 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h47 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact16 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact226 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact17 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic14 _ _ fact14 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact18 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic99 _ _ _ Shared02.fact170 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact19 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact20 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact195 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact21 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact221 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact22 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact225 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact231 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact24 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact200 («conditional_rule.sum-scattered» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact25 : ¬(DiscreteTopology (sp1)) :=
  propLogic99 _ _ _ Shared03.fact163 («conditional_rule.sum-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact26 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact196 («conditional_rule.sum-punctiform» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact27 : ¬(ContractibleSpace (sp1)) :=
  propLogic14 _ _ fact15 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact28 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact29 : ¬(CompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact211 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared02.fact210 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact31 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact30 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact32 : SigmaCompactSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact232 Shared03.fact183 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact33 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact185 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact34 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic153 _ _ _ Shared02.fact225 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h88 : Nonempty TopologyByExample.MetricFan := inferInstance
  have _h89 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic113 _ _ _ Shared02.fact226 Shared03.fact175 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact37 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic172 _ _ _ _ _ _ _ Shared02.fact230 Shared03.fact149 Shared02.fact212 Shared02.fact221 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact38 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact39 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic112 _ _ _ Shared03.fact198 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact40 : SecondCountableTopology (sp1) :=
  propLogic96 _ _ _ Shared02.fact230 Shared03.fact149 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact41 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic99 _ _ _ Shared02.fact169 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h104 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h99 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact40 fact41 h104
  exact h99
private theorem fact43 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact159 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact44 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact158 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact45 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact154 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact46 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact153 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact47 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact214 Shared03.fact133 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact48 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic96 _ _ _ Shared02.fact231 Shared03.fact209 («conditional_rule.sum-separable» (X := (TopologyByExample.MetricFan)) (Y := (ℕ → unitInterval)))
private theorem fact49 : ¬(PreconnectedSpace (sp0)) :=
  have h119 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h119
  have h120 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h120
  have _h118 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h121 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact50 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h125 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h125
  have h126 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h126
  have _h124 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h127 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact51 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact226 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact52 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic14 _ _ fact49 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact53 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic97 _ _ _ Shared00.fact212 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact54 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact55 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic97 _ _ _ Shared00.fact240 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact56 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic97 _ _ _ Shared00.fact235 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact57 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic97 _ _ _ Shared00.fact242 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic97 _ _ _ Shared00.fact248 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact59 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic97 _ _ _ Shared00.fact229 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact60 : ¬(DiscreteTopology (sp0)) :=
  propLogic99 _ _ _ Shared02.fact221 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact61 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic97 _ _ _ Shared00.fact226 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact62 : ¬(ContractibleSpace (sp0)) :=
  propLogic14 _ _ fact50 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact63 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact64 : ¬(CompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact211 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact65 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact210 («conditional_rule.sum-weakly-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact66 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact65 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact67 : SigmaCompactSpace (sp0) :=
  propLogic96 _ _ _ Shared00.fact234 Shared02.fact232 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact68 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared02.fact227 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact69 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic108 _ _ _ Shared02.fact225 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact70 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h169 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h169
  have h170 : Nonempty TopologyByExample.CombSpace := inferInstance
  let : Nonempty TopologyByExample.CombSpace := h170
  have _h168 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  have _h171 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic142 _ _ _ _ _ Shared00.fact235 Shared02.fact236 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact71 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact70 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic218 _ _ _ _ _ _ _ Shared00.fact230 Shared02.fact230 Shared02.fact212 Shared02.fact221 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact73 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact71 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact74 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic112 _ _ _ Shared02.fact229 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact75 : SecondCountableTopology (sp0) :=
  propLogic96 _ _ _ Shared00.fact230 Shared02.fact230 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact76 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic97 _ _ _ Shared00.fact199 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h186 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h181 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact75 fact76 h186
  exact h181
private theorem fact78 : TopologyByExample.DimAtMostOneSpace (sp0) :=
  propLogic96 _ _ _ Shared00.fact194 Shared02.fact220 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact79 : TopologyByExample.FiniteDimensionalSpace (sp0) :=
  propLogic96 _ _ _ Shared00.fact200 Shared02.fact222 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact80 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic96 _ _ _ Shared00.fact191 Shared02.fact218 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact81 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic96 _ _ _ Shared00.fact243 Shared02.fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact82 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic96 _ _ _ Shared00.fact157 Shared02.fact214 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact83 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic96 _ _ _ Shared00.fact232 Shared02.fact231 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.MetricFan)))
private theorem fact84 : ¬(PreconnectedSpace (sp6)) :=
  have _h200 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h201 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact85 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h204 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h205 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact86 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic99 _ _ _ Shared02.fact226 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact87 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic14 _ _ fact84 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact88 : T1Space (sp6) :=
  propLogic96 _ _ _ Shared02.fact338 Shared02.fact235 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact89 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact90 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic39 _ _ _ fact88 fact89 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp6)))
private theorem fact91 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact92 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact95 : ¬(DiscreteTopology (sp6)) :=
  propLogic97 _ _ _ Shared02.fact356 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact96 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact97 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  propLogic96 _ _ _ Shared02.fact339 Shared02.fact224 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact98 : ¬(ContractibleSpace (sp6)) :=
  propLogic14 _ _ fact85 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact99 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact84 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact100 : ¬(CompactSpace (sp6)) :=
  propLogic99 _ _ _ Shared02.fact211 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact101 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  propLogic99 _ _ _ Shared02.fact210 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact102 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact103 : SigmaCompactSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact335 Shared02.fact232 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact104 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact105 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic108 _ _ _ Shared02.fact225 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact106 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h248 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have _h249 : Nonempty TopologyByExample.MetricFan := inferInstance
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared02.fact236 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact107 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact106 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact108 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic218 _ _ _ _ _ _ _ Shared02.fact344 Shared02.fact230 Shared02.fact212 Shared02.fact221 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact107 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact110 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic126 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact111 : SecondCountableTopology (sp6) :=
  propLogic96 _ _ _ Shared02.fact344 Shared02.fact230 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact112 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic97 _ _ _ Shared02.fact348 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h264 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h259 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact111 fact112 h264
  exact h259
private theorem fact114 : TopologyByExample.DimAtMostOneSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact340 Shared02.fact220 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact115 : TopologyByExample.FiniteDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact341 Shared02.fact222 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact116 : TopologyByExample.CountableDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact345 Shared02.fact218 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact117 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact368 Shared02.fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact331 Shared02.fact214 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact119 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic96 _ _ _ Shared02.fact362 Shared02.fact231 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact120 : ¬(PreconnectedSpace (sp2)) :=
  have _h278 : Nonempty (ℕ → Bool) := inferInstance
  have _h279 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact121 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h282 : Nonempty (ℕ → Bool) := inferInstance
  have _h283 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact122 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact123 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact120 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact124 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
private theorem fact125 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact126 : T1Space (sp2) :=
  propLogic55 _ _ _ Shared02.fact78 fact125 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact127 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
private theorem fact128 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact129 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
private theorem fact130 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h299 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic7 _ _ fact129 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact131 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic20 _ _ _ fact128 fact130 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic41 _ _ _ fact131 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact133 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic39 _ _ _ fact126 fact132 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact134 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ fact131 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact135 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic41 _ _ _ fact134 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact136 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact134 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact137 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic41 _ _ _ fact136 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact138 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
private theorem fact139 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
private theorem fact140 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic81 _ _ _ _ fact138 fact125 fact139 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic41 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact143 : ¬(DiscreteTopology (sp2)) :=
  propLogic36 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact144 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ fact131 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact145 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic41 _ _ _ fact144 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact146 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
private theorem fact147 : TopologyByExample.HasCountableDispersionSet (sp2) :=
  propLogic55 _ _ _ Shared02.fact92 fact146 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact148 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact121 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact149 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact150 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
private theorem fact151 : ¬(CompactSpace (sp2)) :=
  propLogic41 _ _ _ fact150 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
private theorem fact153 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact154 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact155 : RegularSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact94 fact154 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact156 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
private theorem fact157 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact158 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact95 fact157 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact159 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact155 fact158 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact160 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact161 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic4 _ _ _ fact160 fact157 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact162 : SigmaCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact100 fact161 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact163 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic36 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact164 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact165 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic15 _ _ _ _ fact164 fact125 fact130 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact166 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic49 _ _ _ Shared02.fact84 fact165 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact167 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h359 : Nonempty (ℕ → Bool) := inferInstance
  have _h360 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact113 fact164 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact168 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact167 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact169 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact170 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
private theorem fact171 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic53 _ _ _ _ _ fact170 fact125 fact169 fact130 (fun _ _ _ _ ↦ «conditional_rule.countable-dense-homogeneous-rigid-t1-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact172 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h369 : Nonempty (ℕ → Bool) := inferInstance
  have _h370 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact111 fact169 Shared02.fact113 fact164 fact171 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact173 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact168 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact174 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic51 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact175 : SecondCountableTopology (sp2) :=
  propLogic55 _ _ _ Shared02.fact74 fact138 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact176 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic41 _ _ _ fact139 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h381 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h376 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact175 fact176 h381
  exact h376
private theorem fact178 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ _ _ _ fact161 fact154 fact125 fact146 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact179 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact88 fact178 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact180 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact181 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact89 fact180 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact182 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ _ _ fact180 fact138 fact154 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact183 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact87 fact182 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact184 : PerfectlyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact185 : CompletelyNormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact186 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic12 _ _ _ _ fact138 fact185 fact182 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact187 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact120 fact186 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact188 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact57 fact152 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact189 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact111 fact169 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact190 : ¬(PreconnectedSpace (sp4)) :=
  have _h407 : Nonempty Unit := inferInstance
  have _h408 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact191 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h411 : Nonempty Unit := inferInstance
  have _h412 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact192 : LocallyConnectedSpace (sp4) :=
  propLogic55 _ _ _ Shared01.fact94 Shared03.fact337 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact193 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic14 _ _ fact190 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact194 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic41 _ _ _ Shared03.fact333 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact195 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact194 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact196 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact339 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact197 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact343 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact198 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact344 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact346 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact200 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact341 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact201 : ¬(DiscreteTopology (sp4)) :=
  propLogic41 _ _ _ Shared03.fact332 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact202 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact340 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact203 : ¬(ContractibleSpace (sp4)) :=
  propLogic14 _ _ fact191 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact204 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact205 : ¬(CompactSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact311 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact206 : ¬(WeaklyLocallyCompactSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact345 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact207 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic14 _ _ fact206 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp4)))
private theorem fact208 : ¬(SigmaCompactSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact310 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact209 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic36 _ _ _ Shared01.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact210 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic157 _ _ _ Shared01.fact93 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h453 : Nonempty Unit := inferInstance
  have _h454 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 Shared03.fact317 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact212 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic14 _ _ fact211 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact213 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h459 : Nonempty Unit := inferInstance
  have _h460 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact101 Shared03.fact319 Shared01.fact105 Shared03.fact317 Shared03.fact326 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic14 _ _ fact212 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact215 : TopologyByExample.RigidSpace (sp4) :=
  have _h465 : Nonempty Unit := inferInstance
  have _h466 : Nontrivial TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 Shared03.fact317 Shared01.fact97 Shared03.fact322 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact216 : SecondCountableTopology (sp4) :=
  propLogic55 _ _ _ Shared01.fact100 Shared03.fact321 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic41 _ _ _ Shared03.fact334 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h473 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * - 
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h468 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact216 fact217 h473
  exact h468
private theorem fact219 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact331 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact220 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact330 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact221 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact328 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact222 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic41 _ _ _ Shared03.fact327 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact223 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic55 _ _ _ Shared01.fact83 Shared03.fact308 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact224 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic55 _ _ _ Shared01.fact101 Shared03.fact319 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact225 : ¬(PreconnectedSpace (sp7)) :=
  have _h487 : Nonempty Unit := inferInstance
  have _h488 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact226 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h491 : Nonempty Unit := inferInstance
  have _h492 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact227 : LocallyConnectedSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact94 Shared00.fact377 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact228 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic14 _ _ fact225 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact229 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic41 _ _ _ Shared00.fact354 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact230 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact231 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact381 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact232 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact379 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact233 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact382 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact384 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact371 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact236 : ¬(DiscreteTopology (sp7)) :=
  propLogic41 _ _ _ Shared00.fact372 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact237 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact380 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact238 : ¬(ContractibleSpace (sp7)) :=
  propLogic14 _ _ fact226 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact239 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic7 _ _ fact225 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact240 : CompactSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact80 Shared00.fact345 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact241 : RegularSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact99 Shared00.fact367 («conditional_rule.sum-regular» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact242 : WeaklyLocallyCompactSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact107 Shared00.fact347 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact243 : LocallyCompactSpace (sp7) :=
  propLogic1 _ _ _ fact241 fact242 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp7)))
private theorem fact244 : SigmaCompactSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact102 Shared00.fact374 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact245 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic36 _ _ _ Shared01.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact246 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic157 _ _ _ Shared01.fact93 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact247 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h535 : Nonempty Unit := inferInstance
  have _h536 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 Shared00.fact352 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact248 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic14 _ _ fact247 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact249 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h541 : Nonempty Unit := inferInstance
  have _h542 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact101 Shared00.fact362 Shared01.fact105 Shared00.fact352 Shared00.fact365 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic14 _ _ fact248 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact251 : TopologyByExample.RigidSpace (sp7) :=
  have _h547 : Nonempty Unit := inferInstance
  have _h548 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 Shared00.fact352 Shared01.fact97 Shared00.fact356 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact252 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic215 _ _ _ _ _ Shared01.fact80 Shared00.fact345 Shared00.fact376 («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact253 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic41 _ _ _ Shared00.fact373 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact254 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact369 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact255 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact91 Shared00.fact366 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact256 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact88 Shared00.fact368 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact257 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact106 Shared00.fact383 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact258 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact83 Shared00.fact348 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact259 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact101 Shared00.fact362 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact260 : ¬(PreconnectedSpace (sp3)) :=
  have _h567 : Nonempty Unit := inferInstance
  have _h568 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact261 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h571 : Nonempty Unit := inferInstance
  have _h572 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact262 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
private theorem fact263 : LocallyConnectedSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact94 fact262 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact264 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact260 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact265 : T1Space (sp3) :=
  propLogic55 _ _ _ Shared01.fact104 fact125 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact266 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic41 _ _ _ fact131 («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact267 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic39 _ _ _ fact265 fact266 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact268 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic41 _ _ _ fact134 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact269 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic41 _ _ _ fact136 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact270 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact271 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic220 _ _ _ _ fact125 fact170 fact130 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic41 _ _ _ fact271 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact273 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ fact140 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact274 : ¬(DiscreteTopology (sp3)) :=
  propLogic41 _ _ _ fact273 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact275 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic41 _ _ _ fact144 («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact276 : TopologyByExample.HasCountableDispersionSet (sp3) :=
  propLogic55 _ _ _ Shared01.fact92 fact146 («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact277 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact261 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact278 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact260 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact279 : ¬(CompactSpace (sp3)) :=
  propLogic41 _ _ _ fact150 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact280 : RegularSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact99 fact154 («conditional_rule.sum-regular» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact281 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact107 fact157 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact282 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact280 fact281 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact283 : SigmaCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact102 fact161 («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact284 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared01.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact285 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic157 _ _ _ Shared01.fact93 («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact286 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h621 : Nonempty Unit := inferInstance
  have _h622 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 fact164 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact287 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact286 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact288 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h627 : Nonempty Unit := inferInstance
  have _h628 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact101 fact169 Shared01.fact105 fact164 fact171 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact289 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact287 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact290 : TopologyByExample.RigidSpace (sp3) :=
  have _h633 : Nonempty Unit := inferInstance
  have _h634 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact105 fact164 Shared01.fact97 fact170 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact291 : SecondCountableTopology (sp3) :=
  propLogic55 _ _ _ Shared01.fact100 fact138 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact292 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic41 _ _ _ fact139 («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h641 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h636 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact291 fact292 h641
  exact h636
private theorem fact294 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact89 fact178 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact295 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact91 fact180 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact296 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact88 fact182 («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact297 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact106 fact186 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact298 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact83 fact152 («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact299 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic55 _ _ _ Shared01.fact101 fact169 («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact300 : ¬(PreconnectedSpace (sp5)) :=
  have _h655 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h656 : Nonempty Unit := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact301 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h659 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h660 : Nonempty Unit := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact302 : LocallyConnectedSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact235 Shared01.fact94 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact303 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact300 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact304 : T1Space (sp5) :=
  propLogic96 _ _ _ Shared01.fact222 Shared01.fact104 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact305 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ Shared01.fact241 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact306 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic39 _ _ _ fact304 fact305 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact307 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic97 _ _ _ Shared01.fact240 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact308 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic97 _ _ _ Shared01.fact242 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact309 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic97 _ _ _ Shared01.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic97 _ _ _ Shared01.fact238 («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact311 : ¬(DiscreteTopology (sp5)) :=
  propLogic97 _ _ _ Shared01.fact234 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact312 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic97 _ _ _ Shared01.fact237 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact313 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic96 _ _ _ Shared01.fact229 Shared01.fact92 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact314 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact301 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact315 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact300 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact316 : CompactSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact209 Shared01.fact80 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact317 : RegularSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact228 Shared01.fact99 («conditional_rule.sum-regular» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact318 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact239 Shared01.fact107 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact319 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact320 : SigmaCompactSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact227 Shared01.fact102 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact321 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic99 _ _ _ Shared01.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact322 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic108 _ _ _ Shared01.fact93 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact323 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h705 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h706 : Nonempty Unit := inferInstance
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 Shared01.fact105 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact324 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact323 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact325 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h711 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h712 : Nonempty Unit := inferInstance
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact223 Shared01.fact101 Shared01.fact215 Shared01.fact105 Shared01.fact226 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact326 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact324 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact327 : TopologyByExample.RigidSpace (sp5) :=
  have _h717 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  have _h718 : Nonempty Unit := inferInstance
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact215 Shared01.fact105 Shared01.fact221 Shared01.fact97 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact328 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic134 _ _ _ _ _ Shared01.fact209 Shared01.fact80 Shared01.fact219 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact329 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic97 _ _ _ Shared01.fact218 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact330 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact230 Shared01.fact89 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact331 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact231 Shared01.fact91 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact332 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact232 Shared01.fact88 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact333 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact243 Shared01.fact106 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact334 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact210 Shared01.fact83 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact335 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic96 _ _ _ Shared01.fact223 Shared01.fact101 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact336 : PreconnectedSpace (ℝ × ℝ) :=
  propLogic76 _ _ Shared03.fact243 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact337 : TopologyByExample.PathPreconnectedSpace (ℝ × ℝ) :=
  propLogic76 _ _ Shared03.fact242 Shared03.fact242 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact338 : ¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ)) :=
  propLogic223 _ _ Shared03.fact248 Shared03.fact248 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℝ)) (Y := (ℝ)))
private theorem fact339 : ¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ)) :=
  propLogic7 _ _ Shared02.fact388 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (ℝ × ℝ)))
private theorem fact340 : ContractibleSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_contractible
private theorem fact341 : ¬(TopologyByExample.FixedPointProperty (ℝ × ℝ)) :=
  propLogic78 _ _ Shared03.fact247 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h747 : (SecondCountableTopology (ℝ × ℝ)) → (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := by
    clear * - 
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : SecondCountableTopology (ℝ × ℝ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))
  have h746 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (SecondCountableTopology (ℝ × ℝ)) Shared02.fact401 Shared02.fact384 h747
  exact h746
private theorem fact343 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic184 _ _ _ _ fact157 fact124 fact130 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact344 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact343 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact345 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact346 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic16 _ _ _ _ _ fact124 fact345 fact161 fact127 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact347 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic19 _ _ _ fact170 fact130 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact348 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ fact347 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact349 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic14 _ _ fact348 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h763 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * - 
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h762 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact138 fact139 h763
  exact h762
private theorem fact351 : PreconnectedSpace Unit :=
  propLogic2 _ _ Shared01.fact78 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact352 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact353 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact354 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic2 _ _ Shared01.fact81 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem fact355 : TopologyByExample.HasDispersionPoint Unit :=
  have _h771 : Nonempty Unit := inferInstance
  propLogic2 _ _ Shared01.fact81 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact356 : ZeroDimensionalSpace Unit :=
  propLogic0 _ _ Shared01.fact82 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact357 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared01.fact82 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact358 : T0Space Unit :=
  propLogic0 _ _ fact357 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Unit)))
private theorem fact359 : TotallySeparatedSpace Unit :=
  propLogic52 _ _ _ fact356 fact358 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem fact360 : LocallyCompactSpace Unit :=
  propLogic21 _ _ _ fact351 Shared01.fact79 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
private theorem fact361 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact362 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact363 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic0 _ _ fact362 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h788 : (CompactSpace Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Unit
      intro h1 h2
      let : CompactSpace Unit := h1
      let : TopologyByExample.EmbeddableInRealLine Unit := h2
      exact («conditional_rule.compact-embeddable-in-real-line-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h787 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic21 (CompactSpace Unit) (TopologyByExample.EmbeddableInRealLine Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) Shared01.fact80 Shared01.fact79 h788
    exact h787
-- 0000000000000000000000100000111: sum(plane, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (ℕ → ℕ)), @OrderTopology ((ℝ × ℝ) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → ℕ))) := ⟨fact0, fact1, Shared02.fact390, fact2, fact3, Shared02.fact414, Shared02.fact408, Shared02.fact417, Shared02.fact429, Shared02.fact394, Shared02.fact383, Shared02.fact393, Shared02.fact389, fact4, fact5, Shared02.fact371, fact6, Shared02.fact405, fact7, fact8, fact9, fact10, Shared02.fact376, fact11, fact12, fact13, Shared02.fact385, Shared02.fact382, Shared02.fact387, Shared02.fact380, Shared02.fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((ℝ × ℝ) ⊕ (ℕ → ℕ)) = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  Core.mk_realises 1883242496 (dec_false fact0) (dec_false fact1) (dec_false Shared02.fact390) (dec_false fact2) (dec_false fact3) (dec_false Shared02.fact414) (dec_false Shared02.fact408) (dec_false Shared02.fact417) (dec_false Shared02.fact429) (dec_false Shared02.fact394) (dec_false Shared02.fact383) (dec_false Shared02.fact393) (dec_false Shared02.fact389) (dec_false fact4) (dec_false fact5) (dec_false Shared02.fact371) (dec_false fact6) (dec_false Shared02.fact405) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true Shared02.fact376) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false Shared02.fact385) (dec_false Shared02.fact382) (dec_true Shared02.fact387) (dec_true Shared02.fact380) (dec_true Shared02.fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883242496 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (ℕ → ℕ)), inferInstance, ⟨Shared02.fact374, Shared02.fact404⟩, realises5⟩
-- 0000000000000000010100000000000: sum(metric-fan, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (SigmaCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), @OrderTopology ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)))) := ⟨fact14, fact15, fact16, fact17, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact18, fact27, fact28, fact29, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact42, fact41, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)) = (fun i ↦ (655360 : Nat).testBit i.val) :=
  Core.mk_realises 655360 (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact18) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_true fact32) (dec_false fact33) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact42) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (655360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact47, fact48⟩, realises19⟩
-- 0000000000000000010100000001111: sum(product(cantor-set, comb-space), metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan))) := ⟨fact49, fact50, fact51, fact52, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact53, fact62, fact63, fact64, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact77, fact76, fact78, fact79, fact80, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  Core.mk_realises 2013921280 (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact53) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact77) (dec_false fact76) (dec_true fact78) (dec_true fact79) (dec_true fact80) (dec_true fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013921280 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact82, fact83⟩, realises23⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact84, fact85, fact86, fact87, fact90, fact89, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact113, fact112, fact114, fact115, fact116, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact90) (dec_false fact89) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact113) (dec_false fact112) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_true fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact118, fact119⟩, realises57⟩
-- 0000000000001000110000000001111: sum(cantor-set, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact120, fact121, fact122, fact123, fact133, fact132, fact135, fact137, fact141, fact142, fact143, fact145, fact147, fact148, fact149, fact151, fact159, fact162, fact163, fact166, fact167, fact168, fact172, fact173, fact174, fact177, fact176, fact179, fact181, fact183, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  Core.mk_realises 2013466624 (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact133) (dec_false fact132) (dec_false fact135) (dec_false fact137) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact145) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact151) (dec_true fact159) (dec_true fact162) (dec_false fact163) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact177) (dec_false fact176) (dec_true fact179) (dec_true fact181) (dec_true fact183) (dec_true fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact188, fact189⟩, realises58⟩
-- 0010000000000000000100001000000: sum(one-point-space, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidRealPower)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidRealPower)))) := ⟨fact190, fact191, fact192, fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact194, fact203, fact204, fact205, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact218, fact217, fact219, fact220, fact221, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidRealPower)) = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  Core.mk_realises 17301508 (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact194) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact218) (dec_false fact217) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17301508 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact223, fact224⟩, realises107⟩
-- 0010000000000001110100001000111: sum(one-point-space, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) := ⟨fact225, fact226, fact227, fact228, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact229, fact238, fact239, fact240, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  Core.mk_realises 1896579076 (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact229) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_true fact243) (dec_true fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨fact258, fact259⟩, realises130⟩
-- 0010000000001000110100001001111: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨fact260, fact261, fact263, fact264, fact267, fact266, fact268, fact269, fact270, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact293, fact292, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  Core.mk_realises 2030768132 (dec_false fact260) (dec_false fact261) (dec_true fact263) (dec_false fact264) (dec_false fact267) (dec_false fact266) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact282) (dec_true fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact293) (dec_false fact292) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact298, fact299⟩, realises139⟩
-- 0010000000001001110100001001111: sum(rigid-dendrite, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Unit)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) := ⟨fact300, fact301, fact302, fact303, fact306, fact305, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Unit)) = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  Core.mk_realises 2030800900 (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact306) (dec_false fact305) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Unit)), inferInstance, ⟨fact334, fact335⟩, realises147⟩
-- 1110000000000100110011110000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (PreconnectedSpace (ℝ × ℝ)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × ℝ)) ∧ (LocallyConnectedSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ × ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × ℝ))) ∧ (¬(DiscreteTopology (ℝ × ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ))) ∧ (ContractibleSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × ℝ))) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (SigmaCompactSpace (ℝ × ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ × ℝ))) ∧ (¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ)) := ⟨fact336, fact337, Shared01.fact142, fact338, fact339, Shared02.fact413, Shared02.fact407, Shared02.fact416, Shared02.fact428, Shared01.fact151, Shared01.fact128, Shared02.fact392, Shared02.fact388, fact340, fact341, Shared01.fact111, Shared01.fact139, Shared01.fact159, Shared01.fact144, Shared01.fact136, Shared01.fact137, Shared01.fact109, Shared02.fact375, Shared01.fact108, Shared01.fact148, fact342, Shared02.fact384, Shared02.fact381, Shared02.fact386, Shared02.fact379, Shared02.fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  Core.mk_realises 1894981639 (dec_true fact336) (dec_true fact337) (dec_true Shared01.fact142) (dec_false fact338) (dec_false fact339) (dec_false Shared02.fact413) (dec_false Shared02.fact407) (dec_false Shared02.fact416) (dec_false Shared02.fact428) (dec_false Shared01.fact151) (dec_false Shared01.fact128) (dec_false Shared02.fact392) (dec_false Shared02.fact388) (dec_true fact340) (dec_false fact341) (dec_false Shared01.fact111) (dec_true Shared01.fact139) (dec_true Shared01.fact159) (dec_false Shared01.fact144) (dec_false Shared01.fact136) (dec_true Shared01.fact137) (dec_true Shared01.fact109) (dec_true Shared02.fact375) (dec_true Shared01.fact108) (dec_false Shared01.fact148) (dec_false fact342) (dec_false Shared02.fact384) (dec_false Shared02.fact381) (dec_true Shared02.fact386) (dec_true Shared02.fact379) (dec_true Shared02.fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1894981639 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, ⟨Shared02.fact373, Shared02.fact403⟩, realises177⟩
-- 1110000000001100110000001001111: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite) ∧ (ContractibleSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (LocallyCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) := ⟨fact164, fact128, fact262, fact343, fact344, fact131, fact134, fact136, fact140, fact271, fact273, fact144, fact146, fact127, fact129, fact150, fact156, fact161, fact346, fact165, fact347, fact348, fact171, fact349, fact170, fact350, fact139, fact178, fact180, fact182, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  Core.mk_realises 2030252039 (dec_true fact164) (dec_true fact128) (dec_true fact262) (dec_false fact343) (dec_false fact344) (dec_false fact131) (dec_false fact134) (dec_false fact136) (dec_false fact140) (dec_false fact271) (dec_false fact273) (dec_false fact144) (dec_true fact146) (dec_true fact127) (dec_false fact129) (dec_false fact150) (dec_true fact156) (dec_true fact161) (dec_false fact346) (dec_false fact165) (dec_false fact347) (dec_false fact348) (dec_false fact171) (dec_false fact349) (dec_true fact170) (dec_false fact350) (dec_false fact139) (dec_true fact178) (dec_true fact180) (dec_true fact182) (dec_true fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, ⟨fact152, fact169⟩, realises185⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨fact351, fact353, Shared01.fact94, fact354, fact355, Shared01.fact103, Shared01.fact105, fact359, fact356, fact357, Shared01.fact82, Shared01.fact98, Shared01.fact92, fact352, Shared01.fact78, Shared01.fact80, fact360, Shared01.fact102, Shared01.fact96, Shared01.fact93, fact363, fact362, Shared01.fact87, fact361, Shared01.fact97, fact364, Shared01.fact79, Shared01.fact89, Shared01.fact91, Shared01.fact88, Shared01.fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true fact351) (dec_true fact353) (dec_true Shared01.fact94) (dec_true fact354) (dec_true fact355) (dec_true Shared01.fact103) (dec_true Shared01.fact105) (dec_true fact359) (dec_true fact356) (dec_true fact357) (dec_true Shared01.fact82) (dec_true Shared01.fact98) (dec_true Shared01.fact92) (dec_true fact352) (dec_true Shared01.fact78) (dec_true Shared01.fact80) (dec_true fact360) (dec_true Shared01.fact102) (dec_false Shared01.fact96) (dec_true Shared01.fact93) (dec_true fact363) (dec_true fact362) (dec_true Shared01.fact87) (dec_true fact361) (dec_true Shared01.fact97) (dec_true fact364) (dec_true Shared01.fact79) (dec_true Shared01.fact89) (dec_true Shared01.fact91) (dec_true Shared01.fact88) (dec_true Shared01.fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨Shared01.fact83, Shared01.fact101⟩, realises190⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
