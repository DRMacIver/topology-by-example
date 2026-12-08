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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SineCurves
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
import TopologyByExample.Theorems.PolishSpacesClassic2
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev sp1 := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private theorem fact0 : ¬(PreconnectedSpace (sp1)) :=
  have h3 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h3
  have _h2 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  have _h4 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h5
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h9 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h9
  have _h8 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h11 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h11
  have _h10 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h11
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact2 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ _ Shared03.fact50 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact3 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact4 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact3 («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact5 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic24 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact6 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact77 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact7 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact16 fact6 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact8 : T1Space (sp1) :=
  propLogic64 _ _ _ fact7 Shared01.fact42 («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact10 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact9 («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic23 _ _ _ fact8 fact10 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp1)))
private theorem fact12 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact13 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic47 _ _ _ fact12 («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact14 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact15 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic47 _ _ _ fact14 («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact16 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic47 _ _ _ fact16 («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact19 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ fact18 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact20 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic47 _ _ _ fact19 («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact21 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ Shared03.fact49 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact22 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic43 _ _ _ fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact23 : ¬(DiscreteTopology (sp1)) :=
  propLogic47 _ _ _ fact22 («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact24 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact25 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic47 _ _ _ fact24 («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact26 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact27 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
private theorem fact28 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact17 fact27 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact29 : TopologyByExample.HasCountableDispersionSet (sp1) :=
  propLogic64 _ _ _ fact28 Shared01.fact21 («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact30 : ¬(ContractibleSpace (sp1)) :=
  propLogic24 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact31 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact32 : ¬(CompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact33 : RegularSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact70 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact34 : RegularSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact14 fact33 («conditional_rule.sum-regular» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact35 : RegularSpace (sp1) :=
  propLogic64 _ _ _ fact34 Shared01.fact27 («conditional_rule.sum-regular» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact36 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact37 : WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact5 fact36 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact38 : WeaklyLocallyCompactSpace (sp1) :=
  propLogic64 _ _ _ fact37 Shared01.fact28 («conditional_rule.sum-weakly-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact39 : LocallyCompactSpace (sp1) :=
  propLogic1 _ _ _ fact35 fact38 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp1)))
private theorem fact40 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic52 _ _ Shared03.fact43 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact41 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact13 fact40 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact42 : SigmaCompactSpace (sp1) :=
  propLogic64 _ _ _ fact41 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact43 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic43 _ _ _ Shared01.fact31 («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact44 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h99 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h99
  have _h98 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  have h101 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h101
  have _h100 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h101
    exact (inferInstance))
  propLogic69 _ _ _ fact3 Shared01.fact30 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic24 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact47 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact43 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact48 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact79 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact49 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact72 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact50 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact63 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact51 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact50 fact21 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact52 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h118 : Nonempty (ℕ → Bool) := inferInstance
  propLogic74 _ _ _ _ _ _ fact47 fact48 fact49 fact6 fact51 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact53 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ Shared00.fact12 fact52 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact54 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic1 _ _ _ fact53 Shared01.fact15 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic24 _ _ fact46 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact56 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact38 («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact57 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact22 fact49 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact58 : SecondCountableTopology (sp1) :=
  propLogic64 _ _ _ fact57 Shared01.fact39 («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact59 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic47 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact60 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic47 _ _ _ fact59 («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h135 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h126 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact58 fact60 h135
  exact h126
private theorem fact62 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact63 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact18 fact62 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact64 : TopologyByExample.DimAtMostOneSpace (sp1) :=
  propLogic64 _ _ _ fact63 Shared01.fact18 («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact65 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact66 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact19 fact65 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact67 : TopologyByExample.FiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact66 Shared01.fact19 («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact68 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact69 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact23 fact68 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact70 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact69 Shared01.fact17 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact71 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h158 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h157 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact71 h158
    exact h157
private theorem fact73 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact49 fact72 fact68 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact74 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact44 fact73 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact75 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic64 _ _ _ fact74 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact45 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact77 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact6 fact76 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact78 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic64 _ _ _ fact77 Shared01.fact5 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact79 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ Shared03.fact73 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact80 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic64 _ _ _ Shared00.fact40 fact79 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
private theorem fact81 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic64 _ _ _ fact80 Shared01.fact13 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact82 : ¬(PreconnectedSpace (sp0)) :=
  have _h175 : Nonempty (ℕ → ℝ) := inferInstance
  have h177 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h177
  have _h176 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact83 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h180 : Nonempty (ℕ → ℝ) := inferInstance
  have h182 : Nonempty unitInterval := inferInstance
  let : Nonempty unitInterval := h182
  have _h181 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact84 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic91 _ _ _ Shared00.fact102 Shared00.fact87 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact85 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact107 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact86 : LocallyConnectedSpace (sp0) :=
  propLogic79 _ _ _ fact84 fact85 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact87 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic24 _ _ fact82 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact88 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact89 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic55 _ _ _ fact88 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact90 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact91 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic93 _ _ _ Shared03.fact118 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic48 _ _ _ fact91 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact93 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic93 _ _ _ Shared03.fact117 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact94 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic48 _ _ _ fact93 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact95 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic93 _ _ _ Shared03.fact119 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem fact96 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic48 _ _ _ fact95 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact97 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic93 _ _ _ Shared03.fact121 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ fact97 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact99 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic93 _ _ _ Shared03.fact111 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem fact100 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic48 _ _ _ fact99 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact101 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic93 _ _ _ Shared03.fact97 («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem fact102 : ¬(DiscreteTopology (sp0)) :=
  propLogic48 _ _ _ fact101 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact103 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic93 _ _ _ Shared03.fact109 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem fact104 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic48 _ _ _ fact103 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact105 : ¬(ContractibleSpace (sp0)) :=
  propLogic24 _ _ fact83 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact106 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact107 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic94 _ _ Shared00.fact82 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact108 : ¬(CompactSpace (sp0)) :=
  propLogic55 _ _ _ fact107 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact109 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact110 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact109 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact111 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic24 _ _ fact110 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact112 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic51 _ _ Shared00.fact82 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact113 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact112 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact114 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic95 _ _ _ Shared03.fact67 («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic48 _ _ _ fact114 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact116 : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic96 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact117 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic80 _ _ _ fact116 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact118 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic45 _ _ Shared00.fact91 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact119 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ _ _ fact118 fact116 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact120 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic24 _ _ fact119 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact121 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact109 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact122 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact114 Shared03.fact73 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact123 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact124 : RegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact110 Shared03.fact70 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (Bool)))
private theorem fact125 : WeaklyLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact86 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact126 : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic1 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact127 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem fact128 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic99 _ _ _ _ _ _ _ _ _ _ fact121 fact122 fact123 fact126 fact127 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact129 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic24 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact130 : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic100 _ _ _ Shared03.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem fact131 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic49 _ _ _ fact130 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact132 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact110 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact133 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact113 Shared03.fact72 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact134 : SecondCountableTopology (sp0) :=
  propLogic79 _ _ _ fact132 fact133 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact135 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact136 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic55 _ _ _ fact135 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h283 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h274 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact134 fact136 h283
  exact h274
private theorem fact138 : RegularSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact106 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact139 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact103 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact140 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact141 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact142 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact143 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic29 _ _ _ _ fact132 fact141 fact142 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact144 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic30 _ _ _ _ fact132 fact138 fact143 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact145 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic24 _ _ fact144 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact146 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic55 _ _ _ fact145 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact147 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact144 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact148 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact143 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact149 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  propLogic55 _ _ _ fact142 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic98 _ _ Shared00.fact83 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact151 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact87 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic79 _ _ _ fact150 fact151 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact153 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic79 _ _ _ fact121 fact122 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact154 : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h315 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h317 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h317
  have _h316 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h317
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact155 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h320 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h322 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h322
  have _h321 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h322
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact156 : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact35 Shared01.fact30 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact157 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic24 _ _ fact154 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact158 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact16 Shared01.fact42 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact159 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact160 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogic23 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact161 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact162 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem fact163 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact164 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem fact165 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem fact166 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem fact167 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact17 Shared01.fact21 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem fact168 : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogic24 _ _ fact155 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact169 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact170 : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic43 _ _ _ Shared01.fact4 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact171 : RegularSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact14 Shared01.fact27 («conditional_rule.sum-regular» (X := (Circle)) (Y := (ℕ)))
private theorem fact172 : WeaklyLocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact5 Shared01.fact28 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact173 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic1 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (ℕ))))
private theorem fact174 : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact13 Shared01.fact40 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact175 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact176 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h367 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h369 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h369
  have _h368 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h369
    exact (inferInstance))
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared01.fact36 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogic24 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact179 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogic1 _ _ _ Shared00.fact12 Shared01.fact15 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem fact180 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogic24 _ _ fact178 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem fact181 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogic86 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact182 : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact22 Shared01.fact39 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem fact183 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic47 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h384 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * - 
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h379 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact182 fact183 h384
  exact h379
private theorem fact185 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact18 Shared01.fact18 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem fact186 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact19 Shared01.fact19 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact187 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact23 Shared01.fact17 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact188 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact44 Shared01.fact44 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact189 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact6 Shared01.fact5 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem fact190 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogic64 _ _ _ Shared00.fact40 Shared01.fact13 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
private theorem fact191 : ¬(PreconnectedSpace ((Circle) × (Bool))) :=
  have _h398 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h400 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h400
  have _h399 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h400
    exact (inferInstance))
  propLogic48 _ _ _ Shared03.fact50 («conditional_rule.product-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact192 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool))) :=
  have _h403 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h405 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h405
  have _h404 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h405
    exact (inferInstance))
  propLogic48 _ _ _ Shared03.fact51 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact193 : LocallyConnectedSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact35 Shared03.fact66 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool))) :=
  propLogic101 _ _ _ Shared00.fact27 Shared03.fact49 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact195 : ¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool))) :=
  propLogic7 _ _ fact194 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := ((Circle) × (Bool))))
private theorem fact196 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool))) :=
  have _h414 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h416 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h416
  have _h415 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h416
    exact (inferInstance))
  propLogic55 _ _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact197 : ¬(TotallyDisconnectedSpace ((Circle) × (Bool))) :=
  have _h419 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h421 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h421
  have _h420 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h421
    exact (inferInstance))
  propLogic55 _ _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact198 : ¬(TotallySeparatedSpace ((Circle) × (Bool))) :=
  have _h424 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h426 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h426
  have _h425 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h426
    exact (inferInstance))
  propLogic55 _ _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact199 : ¬(ZeroDimensionalSpace ((Circle) × (Bool))) :=
  have _h429 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h431 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h431
  have _h430 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h431
    exact (inferInstance))
  propLogic55 _ _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool))) :=
  have _h434 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h436 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h436
  have _h435 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h436
    exact (inferInstance))
  propLogic55 _ _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact201 : ¬(DiscreteTopology ((Circle) × (Bool))) :=
  have h440 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h440
  have _h439 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h440
    exact (inferInstance))
  propLogic85 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool))) :=
  have _h443 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h445 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h445
  have _h444 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h445
    exact (inferInstance))
  propLogic82 _ _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact203 : TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool)) :=
  have _h448 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h450 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h450
  have _h449 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h450
    exact (inferInstance))
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact17 Shared03.fact53 Shared03.fact68 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact204 : ¬(ContractibleSpace ((Circle) × (Bool))) :=
  propLogic55 _ _ _ Shared00.fact11 («conditional_rule.product-contractible» (X := (Circle)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool))) :=
  propLogic82 _ _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact206 : CompactSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact3 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact207 : LocallyCompactSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact33 Shared03.fact65 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact208 : SigmaCompactSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact13 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact209 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool))) :=
  propLogic54 _ _ _ Shared00.fact36 Shared03.fact67 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool))) :=
  propLogic55 _ _ _ Shared00.fact30 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Bool)))
private theorem fact211 : TopologyByExample.HomogeneousSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact29 Shared03.fact63 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact212 : TopologyByExample.BihomogeneousSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact2 Shared03.fact42 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact213 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool)) :=
  propLogic103 _ _ _ _ _ Shared00.fact12 Shared03.fact44 («conditional_rule.product-discrete-cdh» (X := (Circle)) (Y := (Bool)))
private theorem fact214 : TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact0 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (Bool)))
private theorem fact215 : ¬(TopologyByExample.RigidSpace ((Circle) × (Bool))) :=
  have _h475 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h477 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h477
  have _h476 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h477
    exact (inferInstance))
  propLogic82 _ _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact216 : ¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder) :=
  have _h480 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h482 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h482
  have _h481 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h482
    exact (inferInstance))
  propLogic104 _ _ _ _ _ Shared00.fact3 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Bool)))
private theorem fact217 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool))) :=
  have _h485 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h487 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h487
  have _h486 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h487
    exact (inferInstance))
  propLogic82 _ _ _ Shared00.fact26 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (Bool)))
private theorem fact218 : RegularSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact14 Shared03.fact70 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact219 : T1Space ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact16 Shared03.fact77 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact220 : TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool)) :=
  propLogic3 _ _ _ _ _ fact208 fact218 fact219 fact203 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := ((Circle) × (Bool))))
private theorem fact221 : TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact222 : TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact23 Shared03.fact56 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Bool)))
private theorem fact223 : SecondCountableTopology ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact22 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Bool)))
private theorem fact224 : CompletelyNormalSpace ((Circle) × (Bool)) :=
  have h504 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h504
  have _h503 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h504
    exact (inferInstance))
  propLogic90 _ _ _ Shared03.fact44 Shared00.fact8 («conditional_rule.product-with-discrete-second-factor-completely-normal» (X := (Circle)) (Y := (Bool)))
private theorem fact225 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool)) :=
  propLogic12 _ _ _ _ fact223 fact224 fact222 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := ((Circle) × (Bool))))
private theorem fact226 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact6 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Bool)))
private theorem fact227 : TopologicalSpace.SeparableSpace ((Circle) × (Bool)) :=
  propLogic14 _ _ _ Shared00.fact40 Shared03.fact73 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact228 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h512 : Nonempty unitInterval := inferInstance
  have h514 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h514
  have _h513 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h514
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact229 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h517 : Nonempty unitInterval := inferInstance
  have h519 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h519
  have _h518 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h519
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem fact230 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic24 _ _ fact228 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact231 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact102 Shared03.fact77 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic23 _ _ _ fact231 fact91 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact233 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact100 Shared03.fact60 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem fact234 : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic24 _ _ fact229 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact235 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact236 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact84 Shared03.fact43 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact237 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact115 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem fact238 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h538 : Nonempty unitInterval := inferInstance
  have h540 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h540
  have _h539 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h540
    exact (inferInstance))
  propLogic105 _ _ _ _ _ Shared03.fact117 Shared03.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic24 _ _ fact238 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact240 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic24 _ _ fact239 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h547 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h546 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogic106 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared03.fact84 Shared03.fact43 Shared03.fact88 Shared03.fact64 h547
    exact h546
private theorem fact242 : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact93 Shared03.fact55 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem fact243 : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact96 Shared03.fact57 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
private theorem fact244 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact99 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact245 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact94 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact246 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic92 _ _ _ Shared03.fact120 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact247 : ¬(PreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h559 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h561 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h561
  have _h560 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h561
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact248 : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool))) :=
  have _h564 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have h566 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h566
  have _h565 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h566
    exact (inferInstance))
  propLogic41 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact249 : LocallyConnectedSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact35 Shared03.fact66 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (Bool)))
private theorem fact250 : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic24 _ _ fact247 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact251 : T1Space ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact16 Shared03.fact77 («conditional_rule.sum-t1» (X := (Circle)) (Y := (Bool)))
private theorem fact252 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact42 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact253 : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool))) :=
  propLogic23 _ _ _ fact251 fact252 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (Bool))))
private theorem fact254 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact41 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (Bool)))
private theorem fact255 : ¬(TotallySeparatedSpace ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact43 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (Bool)))
private theorem fact256 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact45 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact39 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (Bool)))
private theorem fact258 : ¬(DiscreteTopology ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact25 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (Bool)))
private theorem fact259 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact37 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (Bool)))
private theorem fact260 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact17 Shared03.fact60 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (Bool)))
private theorem fact261 : ¬(ContractibleSpace ((Circle) ⊕ (Bool))) :=
  propLogic24 _ _ fact248 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact262 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool))) :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (Bool))))
private theorem fact263 : CompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact3 Shared03.fact43 («conditional_rule.sum-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact264 : RegularSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact14 Shared03.fact70 («conditional_rule.sum-regular» (X := (Circle)) (Y := (Bool)))
private theorem fact265 : WeaklyLocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact5 Shared03.fact82 («conditional_rule.sum-weakly-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact266 : LocallyCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic1 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := ((Circle) ⊕ (Bool))))
private theorem fact267 : SigmaCompactSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact13 Shared03.fact74 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact268 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact36 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact269 : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool)) :=
  propLogic80 _ _ _ Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact270 : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool))) :=
  have _h611 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  have h613 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h613
  have _h612 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h613
    exact (inferInstance))
  propLogic107 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact10 Shared03.fact68 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (Bool)))
private theorem fact271 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool))) :=
  propLogic24 _ _ fact270 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact272 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool)) :=
  propLogic14 _ _ _ Shared00.fact12 Shared03.fact54 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (Bool)))
private theorem fact273 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool))) :=
  propLogic24 _ _ fact271 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (Bool))))
private theorem fact274 : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool))) :=
  propLogic82 _ _ _ Shared00.fact38 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (Bool)))
private theorem fact275 : ¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder) :=
  propLogic108 _ _ _ _ _ Shared00.fact3 Shared03.fact43 Shared00.fact31 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (Bool)))
private theorem fact276 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool))) :=
  propLogic55 _ _ _ Shared00.fact26 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (Bool)))
private theorem fact277 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact18 Shared03.fact57 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (Bool)))
private theorem fact278 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact19 Shared03.fact58 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact23 Shared03.fact56 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact280 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact44 Shared03.fact81 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (Bool)))
private theorem fact281 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact6 Shared03.fact45 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (Bool)))
private theorem fact282 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (Bool)) :=
  propLogic79 _ _ _ Shared00.fact40 Shared03.fact73 («conditional_rule.sum-separable» (X := (Circle)) (Y := (Bool)))
private theorem fact283 : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
private theorem fact284 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact285 : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
private theorem fact286 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact287 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact288 : T2Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact290 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic28 _ _ _ fact288 fact289 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact291 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact292 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic24 _ _ fact289 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact293 : ¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact292 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact294 : ¬(IndiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic24 _ _ fact284 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact295 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic22 _ _ _ fact283 fact294 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic6 _ _ _ fact287 fact295 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact297 : ¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic24 _ _ fact285 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact298 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic24 _ _ fact289 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact299 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
private theorem fact300 : ¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic24 _ _ fact284 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact301 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
private theorem fact302 : CompactSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
private theorem fact303 : RegularSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact304 : WeaklyLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact305 : LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic1 _ _ _ fact303 fact304 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact306 : SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact307 : BaireSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact308 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic32 _ _ _ _ _ fact288 fact307 fact306 fact301 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact309 : T1Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact310 : ¬(Subsingleton TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic7 _ _ fact297 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact311 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic31 _ _ _ _ fact283 fact309 fact310 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact312 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
private theorem fact313 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic24 _ _ fact312 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact314 : CountablyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact315 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact316 : SecondCountableTopology TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic4 _ _ _ fact314 fact315 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic35 _ _ _ _ _ fact283 fact316 fact307 fact312 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact318 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic24 _ _ fact313 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact319 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := by
  have h694 : (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
  have h693 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) fact283 fact285 h694
  exact h693
private theorem fact321 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
private theorem fact322 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic3 _ _ _ _ _ fact306 fact303 fact309 fact299 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact323 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact324 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic5 _ _ _ _ fact323 fact316 fact303 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact325 : PerfectlyNormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact326 : CompletelyNormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact327 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic12 _ _ _ _ fact316 fact326 fact324 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact328 : LindelofSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact329 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic20 _ _ _ fact287 fact328 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact330 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace) :=
  propLogic6 _ _ _ Shared02.fact0 Shared02.fact27 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
private theorem fact331 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact330 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CombSpace)))
private theorem fact332 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic24 _ _ Shared02.fact15 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
private theorem fact333 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace) :=
  propLogic24 _ _ fact332 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CombSpace)))
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨fact0, fact1, fact4, fact5, fact11, fact10, fact13, fact15, fact17, fact20, fact23, fact25, fact29, fact30, fact31, fact32, fact39, fact42, fact43, fact44, fact45, fact46, fact54, fact55, fact56, fact61, fact60, fact64, fact67, fact70, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false fact0) (dec_false fact1) (dec_false fact4) (dec_false fact5) (dec_false fact11) (dec_false fact10) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact20) (dec_false fact23) (dec_false fact25) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_true fact39) (dec_true fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact61) (dec_false fact60) (dec_true fact64) (dec_true fact67) (dec_true fact70) (dec_true fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨fact78, fact81⟩, realises43⟩
-- 0010000000000000000100000000000: sum(real-power, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) := ⟨fact82, fact83, fact86, fact87, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact89, fact105, fact106, fact108, fact111, fact113, fact115, fact117, fact119, fact120, fact128, fact129, fact131, fact137, fact136, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (524292 : Nat).testBit i.val) :=
  Core.mk_realises 524292 (dec_false fact82) (dec_false fact83) (dec_true fact86) (dec_false fact87) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact89) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_true fact117) (dec_false fact119) (dec_false fact120) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact137) (dec_false fact136) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524292 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨fact152, fact153⟩, realises64⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨fact154, fact155, fact156, fact157, fact160, fact159, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact184, fact183, fact185, fact186, fact187, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact160) (dec_false fact159) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact184) (dec_false fact183) (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨fact189, fact190⟩, realises87⟩
-- 0010000000001001110011110001111: product(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(PreconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (Bool)))) ∧ (LocallyConnectedSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (Bool)))) ∧ (¬(DiscreteTopology ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (Bool))) ∧ (¬(ContractibleSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (Bool)))) ∧ (CompactSpace ((Circle) × (Bool))) ∧ (LocallyCompactSpace ((Circle) × (Bool))) ∧ (SigmaCompactSpace ((Circle) × (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (Bool)))) ∧ (TopologyByExample.HomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.BihomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (Bool))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (Bool))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (Bool)), @OrderTopology ((Circle) × (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (Bool))) := ⟨fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact220, fact221, fact222, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((Circle) × (Bool)) = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  Core.mk_realises 2029228036 (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact220) (dec_true fact221) (dec_true fact222) (dec_true fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2029228036 : Nat).testBit i.val) :=
  ⟨((Circle) × (Bool)), inferInstance, ⟨fact226, fact227⟩, realises91⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨fact228, fact229, fact85, fact230, fact232, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact233, fact234, fact235, fact236, fact126, fact237, fact114, fact116, fact238, fact239, fact127, fact240, fact130, fact241, fact242, fact243, fact244, fact245, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false fact228) (dec_false fact229) (dec_true fact85) (dec_false fact230) (dec_false fact232) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_true fact126) (dec_true fact237) (dec_false fact114) (dec_true fact116) (dec_false fact238) (dec_false fact239) (dec_false fact127) (dec_false fact240) (dec_false fact130) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_true fact244) (dec_true fact245) (dec_true fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨fact151, fact122⟩, realises93⟩
-- 0010000000001001110100100001111: sum(circle, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(PreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (Bool)), @OrderTopology ((Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (Bool))) := ⟨fact247, fact248, fact249, fact250, fact253, fact252, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((Circle) ⊕ (Bool)) = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  Core.mk_realises 2018217988 (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact253) (dec_false fact252) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_true fact266) (dec_true fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018217988 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (Bool)), inferInstance, ⟨fact281, fact282⟩, realises95⟩
-- 1000000000001011110000000001111: closed-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve) ∧ (CompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) := ⟨fact283, fact284, fact285, fact290, fact291, fact289, fact292, fact293, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact305, fact306, fact308, fact311, fact312, fact313, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (TopologyByExample.ClosedTopologistsSineCurve) = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  Core.mk_realises 2013515777 (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact290) (dec_false fact291) (dec_false fact289) (dec_false fact292) (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_true fact301) (dec_true fact302) (dec_true fact305) (dec_true fact306) (dec_false fact308) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedTopologistsSineCurve), inferInstance, ⟨fact286, fact329⟩, realises100⟩
-- 1100000000001111110000000001111: comb-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (PreconnectedSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace) ∧ (¬(LocallyConnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CombSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace)) ∧ (¬(DiscreteTopology TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace) ∧ (ContractibleSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CombSpace) ∧ (CompactSpace TopologyByExample.CombSpace) ∧ (LocallyCompactSpace TopologyByExample.CombSpace) ∧ (SigmaCompactSpace TopologyByExample.CombSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace) := ⟨Shared02.fact11, Shared02.fact34, Shared02.fact24, fact330, fact331, Shared02.fact40, Shared02.fact35, Shared02.fact41, Shared02.fact43, Shared02.fact38, Shared02.fact25, Shared02.fact36, Shared02.fact20, Shared02.fact12, Shared02.fact10, Shared02.fact1, Shared02.fact32, Shared02.fact17, Shared02.fact33, Shared02.fact28, Shared02.fact15, fact332, Shared02.fact16, fact333, Shared02.fact37, Shared02.fact31, Shared02.fact26, Shared02.fact21, Shared02.fact22, Shared02.fact23, Shared02.fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (TopologyByExample.CombSpace) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared02.fact11) (dec_true Shared02.fact34) (dec_false Shared02.fact24) (dec_false fact330) (dec_false fact331) (dec_false Shared02.fact40) (dec_false Shared02.fact35) (dec_false Shared02.fact41) (dec_false Shared02.fact43) (dec_false Shared02.fact38) (dec_false Shared02.fact25) (dec_false Shared02.fact36) (dec_true Shared02.fact20) (dec_true Shared02.fact12) (dec_true Shared02.fact10) (dec_true Shared02.fact1) (dec_true Shared02.fact32) (dec_true Shared02.fact17) (dec_false Shared02.fact33) (dec_false Shared02.fact28) (dec_false Shared02.fact15) (dec_false fact332) (dec_false Shared02.fact16) (dec_false fact333) (dec_false Shared02.fact37) (dec_false Shared02.fact31) (dec_false Shared02.fact26) (dec_true Shared02.fact21) (dec_true Shared02.fact22) (dec_true Shared02.fact23) (dec_true Shared02.fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CombSpace), inferInstance, ⟨Shared02.fact7, Shared02.fact39⟩, realises103⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
