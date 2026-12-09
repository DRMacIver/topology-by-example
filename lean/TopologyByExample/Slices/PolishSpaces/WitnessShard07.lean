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
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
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
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesKeller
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp1 := ((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp3 := (ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp4 := (Bool) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp5 := (Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp6 := (ℕ) × (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp7 := (ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev sp8 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))
private noncomputable abbrev sp9 := (ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))
private noncomputable abbrev sp10 := (Bool) ⊕ (ℕ → unitInterval)
private theorem fact0 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h3 : Nonempty (ℕ → Bool) := inferInstance
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  have _h4 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h5
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact1 : ¬(PreconnectedSpace (sp0)) :=
  have h8 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h8
  have _h7 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h9 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ _ _ fact0 («conditional_rule.product-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h13 : Nonempty (ℕ → Bool) := inferInstance
  have h15 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h15
  have _h14 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h15
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h18 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h18
  have _h17 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h19 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ _ _ fact2 («conditional_rule.product-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ _ Shared03.fact78 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact5 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact6 : ¬(LocallyConnectedSpace (sp0)) :=
  have h27 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h27
  have _h26 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h28 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ _ _ fact5 («conditional_rule.product-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact8 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact7 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact9 : ¬(Subsingleton ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic8 _ _ fact8 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact10 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact12 : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact11 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact13 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact9 fact12 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact14 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact13 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact15 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
private theorem fact16 : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
private theorem fact17 : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic15 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact18 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic12 _ _ _ fact17 fact11 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact19 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h50 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h50
  have _h49 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h51 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact18 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact20 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
private theorem fact21 : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact22 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h57 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h57
  have _h56 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h58 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact21 («conditional_rule.product-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact23 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact21 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact24 : ¬(TotallySeparatedSpace (sp0)) :=
  have h64 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h64
  have _h63 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h65 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact23 («conditional_rule.product-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact25 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
private theorem fact26 : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
private theorem fact27 : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact28 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
private theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic31 _ _ _ _ fact25 fact27 fact28 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact30 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h73 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h73
  have _h72 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h74 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact29 («conditional_rule.product-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact31 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic17 _ _ _ fact27 fact21 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact32 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h80 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h80
  have _h79 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h81 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact31 («conditional_rule.product-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact33 : ¬(DiscreteTopology (sp0)) :=
  have _h84 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ fact8 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact34 : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
private theorem fact35 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic22 _ _ _ _ fact34 fact26 fact21 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact36 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h90 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h90
  have _h89 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h91 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact35 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact37 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact38 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact37 Shared02.fact73 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact39 : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact40 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact41 : RegularSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact99 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact42 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact41 Shared02.fact70 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact43 : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact44 : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact45 : RegularSpace (sp0) :=
  propLogic1 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact46 : T1Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact106 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact47 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact46 Shared02.fact75 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact48 : T1Space (sp0) :=
  propLogic1 _ _ _ fact47 fact27 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact49 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact50 : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact51 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
private theorem fact52 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic24 _ _ _ _ fact25 fact50 fact51 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact53 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic18 _ _ _ _ fact25 fact44 fact52 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact54 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact55 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h130 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h130
  have _h129 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h131 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact54 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact56 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic19 _ _ _ _ _ fact40 fact45 fact48 fact55 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact57 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact58 : ¬(ContractibleSpace (sp0)) :=
  propLogic50 _ _ _ fact57 («conditional_rule.product-contractible» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact59 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact60 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic53 _ _ _ fact59 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact61 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic62 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact62 : ¬(CompactSpace (sp0)) :=
  have h146 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h146
  have _h145 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h147 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ _ _ fact61 («conditional_rule.product-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact63 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact64 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact41 fact63 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact65 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact64 Shared02.fact63 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact66 : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact67 : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic1 _ _ _ fact44 fact66 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact68 : LocallyCompactSpace (sp0) :=
  propLogic1 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : T2Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact105 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact70 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact70 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact71 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact72 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic95 _ _ _ _ _ fact69 fact71 fact37 fact72 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic61 _ _ _ fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact75 : BaireSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
private theorem fact77 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic21 _ _ _ _ _ fact26 fact75 fact39 fact76 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic57 _ _ _ fact74 fact77 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact79 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
private theorem fact80 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact81 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic27 _ _ _ _ fact80 fact27 fact12 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact82 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic56 _ _ _ fact81 («conditional_rule.product-has-isolated-point» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact83 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact97 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact84 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact83 Shared02.fact68 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact85 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
private theorem fact86 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h189 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h189
  have _h188 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h190 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ _ fact84 fact80 fact85 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact87 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact88 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact102 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact89 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact88 Shared02.fact47 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact90 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have h200 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h200
  have _h199 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h201 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ fact84 fact89 fact80 fact25 fact85 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact91 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact92 : ¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_rigidSpace
private theorem fact93 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h207 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h207
  have _h206 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h208 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact92 («conditional_rule.product-rigid-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h212 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * - 
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h211 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) fact25 fact28 h212
  exact h211
private theorem fact95 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h214 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h214
  have _h213 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h215 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic215 _ _ _ _ _ fact34 fact94 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact96 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h219 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h219
  have _h218 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h220 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact28 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact97 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h224 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h224
  have _h223 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h225 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact53 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact98 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h229 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h229
  have _h228 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h230 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact52 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h234 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h234
  have _h233 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h235 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact51 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact100 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact70 Shared02.fact39 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact101 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact100 fact15 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact89 fact102 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(PreconnectedSpace (sp6)) :=
  have h247 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h247
  have _h246 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h247
    exact (inferInstance))
  have _h248 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ Shared02.fact44 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact105 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h252 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h252
  have _h251 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h252
    exact (inferInstance))
  have _h253 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ Shared02.fact45 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact106 : LocallyConnectedSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact62 fact16 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact107 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic101 _ _ _ Shared02.fact43 fact12 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact107 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact109 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have h263 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h263
  have _h262 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h263
    exact (inferInstance))
  have _h264 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact18 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have h268 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h268
  have _h267 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h268
    exact (inferInstance))
  have _h269 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact21 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : ¬(TotallySeparatedSpace (sp6)) :=
  have h273 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h273
  have _h272 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h273
    exact (inferInstance))
  have _h274 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact23 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact112 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h278 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h278
  have _h277 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h278
    exact (inferInstance))
  have _h279 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact29 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact113 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have h283 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h283
  have _h282 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h283
    exact (inferInstance))
  have _h284 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact31 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact114 : ¬(DiscreteTopology (sp6)) :=
  have h288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h288
  have _h287 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h288
    exact (inferInstance))
  propLogic52 _ _ fact11 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact115 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have h292 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h292
  have _h291 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h292
    exact (inferInstance))
  have _h293 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact35 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact116 : SigmaCompactSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact73 fact39 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact117 : RegularSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact70 fact44 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : T1Space (sp6) :=
  propLogic29 _ _ _ Shared02.fact75 fact27 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact119 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have h304 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h304
  have _h303 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h304
    exact (inferInstance))
  have _h305 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact54 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact120 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic19 _ _ _ _ _ fact116 fact117 fact118 fact119 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact121 : ¬(ContractibleSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact46 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact122 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic70 _ _ _ Shared02.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact123 : ¬(CompactSpace (sp6)) :=
  have h314 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h314
  have _h313 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h314
    exact (inferInstance))
  have _h315 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ Shared02.fact38 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact124 : LocallyCompactSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact63 fact67 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact125 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic67 _ _ _ Shared02.fact64 fact77 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact126 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic62 _ _ _ fact81 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h325 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h325
  have _h324 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h325
    exact (inferInstance))
  have _h326 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact68 fact80 fact85 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h332 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h332
  have _h331 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h332
    exact (inferInstance))
  have _h333 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic133 _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact68 Shared02.fact47 fact80 fact25 fact85 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact130 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact128 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact131 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have h339 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h339
  have _h338 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h339
    exact (inferInstance))
  have _h340 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic70 _ _ _ Shared02.fact71 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact132 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have h344 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h344
  have _h343 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h344
    exact (inferInstance))
  have _h345 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic139 _ _ _ _ _ fact34 fact94 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact133 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have h349 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h349
  have _h348 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h349
    exact (inferInstance))
  have _h350 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact28 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact134 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  have h354 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h354
  have _h353 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h354
    exact (inferInstance))
  have _h355 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact53 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact135 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  have h359 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h359
  have _h358 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h359
    exact (inferInstance))
  have _h360 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact52 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact136 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  have h364 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h364
  have _h363 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h364
    exact (inferInstance))
  have _h365 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact51 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact39 fact15 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact138 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact47 fact102 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact139 : ¬(PreconnectedSpace (sp2)) :=
  have _h372 : Nonempty (ℕ → Bool) := inferInstance
  have _h373 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact140 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h376 : Nonempty (ℕ → Bool) := inferInstance
  have _h377 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact141 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic61 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact142 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact143 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic62 _ _ _ fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact144 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact143 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic62 _ _ _ fact18 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact146 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic62 _ _ _ fact21 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact147 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic62 _ _ _ fact23 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact29 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact149 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic61 _ _ _ fact149 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact151 : ¬(DiscreteTopology (sp2)) :=
  propLogic61 _ _ _ fact7 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic62 _ _ _ fact35 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact153 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact154 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact139 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact155 : CompactSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact73 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact156 : CompactSpace (sp2) :=
  propLogic65 _ _ _ fact155 fact34 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact157 : LocallyCompactSpace (sp2) :=
  propLogic65 _ _ _ fact64 fact67 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact158 : SigmaCompactSpace (sp2) :=
  propLogic65 _ _ _ fact37 fact39 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact159 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic61 _ _ _ fact73 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact160 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact161 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact160 fact7 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic67 _ _ _ fact161 fact81 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact163 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h424 : Nonempty (ℕ → Bool) := inferInstance
  have _h425 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ fact83 fact80 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact164 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact165 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h430 : Nonempty (ℕ → Bool) := inferInstance
  have _h431 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ fact88 fact102 fact83 fact80 fact10 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact166 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact167 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact110 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact168 : SecondCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact101 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact169 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact167 fact70 fact168 fact7 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact170 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic70 _ _ _ fact169 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact171 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic218 _ _ _ _ _ fact155 fact34 fact94 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact172 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic62 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact173 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic62 _ _ _ fact54 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact174 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact53 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact175 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact52 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact176 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact51 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact177 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic65 _ _ _ fact70 fact15 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact178 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic65 _ _ _ fact88 fact102 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact179 : ¬(PreconnectedSpace (sp4)) :=
  have h461 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h461
  have _h460 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h461
    exact (inferInstance))
  have _h462 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ _ _ Shared03.fact78 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact180 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h466 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h466
  have _h465 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h466
    exact (inferInstance))
  have _h467 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic50 _ _ _ Shared03.fact79 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact181 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact95 fact16 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact182 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic51 _ _ _ Shared03.fact77 fact12 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact183 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact182 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h477 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h477
  have _h476 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h477
    exact (inferInstance))
  have _h478 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact18 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact185 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h482 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h482
  have _h481 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h482
    exact (inferInstance))
  have _h483 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact21 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact186 : ¬(TotallySeparatedSpace (sp4)) :=
  have h487 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h487
  have _h486 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h487
    exact (inferInstance))
  have _h488 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact23 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact187 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h492 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h492
  have _h491 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h492
    exact (inferInstance))
  have _h493 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact29 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h497 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h497
  have _h496 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h497
    exact (inferInstance))
  have _h498 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic56 _ _ _ fact31 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact189 : ¬(DiscreteTopology (sp4)) :=
  have h502 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h502
  have _h501 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h502
    exact (inferInstance))
  propLogic52 _ _ fact11 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact190 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h506 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h506
  have _h505 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h506
    exact (inferInstance))
  have _h507 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact35 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact191 : SigmaCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact103 fact39 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact192 : RegularSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact99 fact44 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact193 : T1Space (sp4) :=
  propLogic1 _ _ _ Shared03.fact106 fact27 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact194 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h518 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h518
  have _h517 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h518
    exact (inferInstance))
  have _h519 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact54 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact195 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic19 _ _ _ _ _ fact191 fact192 fact193 fact194 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact196 : ¬(ContractibleSpace (sp4)) :=
  propLogic50 _ _ _ Shared03.fact80 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact197 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic53 _ _ _ Shared03.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact198 : CompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact73 fact34 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact199 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact94 fact67 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact200 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared03.fact96 fact77 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact201 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic56 _ _ _ fact81 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact202 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h536 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h536
  have _h535 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h536
    exact (inferInstance))
  have _h537 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact97 fact80 fact85 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact203 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact202 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact204 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have h543 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h543
  have _h542 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h543
    exact (inferInstance))
  have _h544 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact97 Shared03.fact102 fact80 fact25 fact85 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact205 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact206 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h550 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h550
  have _h549 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h550
    exact (inferInstance))
  have _h551 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic53 _ _ _ Shared03.fact100 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact207 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h555 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h555
  have _h554 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h555
    exact (inferInstance))
  have _h556 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic215 _ _ _ _ _ fact34 fact94 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact208 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h560 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h560
  have _h559 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h560
    exact (inferInstance))
  have _h561 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact28 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact209 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have h565 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h565
  have _h564 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h565
    exact (inferInstance))
  have _h566 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact53 («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact210 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have h570 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h570
  have _h569 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h570
    exact (inferInstance))
  have _h571 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact52 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact211 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have h575 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h575
  have _h574 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h575
    exact (inferInstance))
  have _h576 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact51 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact212 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact70 fact15 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact213 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact102 fact102 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact214 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact215 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic183 _ _ _ _ fact15 fact102 fact20 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact216 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact217 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact218 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact219 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact44 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact220 : ¬(PreconnectedSpace (sp3)) :=
  have _h595 : Nonempty (ℕ → ℕ) := inferInstance
  have _h596 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ fact219 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact221 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact45 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
private theorem fact222 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h601 : Nonempty (ℕ → ℕ) := inferInstance
  have _h602 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ fact221 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact223 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic73 _ _ _ Shared02.fact44 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact224 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h607 : Nonempty (ℕ → ℕ) := inferInstance
  have _h608 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ fact223 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact225 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact226 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic8 _ _ fact225 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact227 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic101 _ _ _ fact226 fact12 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact228 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact227 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact229 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h617 : Nonempty (ℕ → ℕ) := inferInstance
  have _h618 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact18 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact230 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h621 : Nonempty (ℕ → ℕ) := inferInstance
  have _h622 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact21 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact231 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h625 : Nonempty (ℕ → ℕ) := inferInstance
  have _h626 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact23 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h629 : Nonempty (ℕ → ℕ) := inferInstance
  have _h630 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic62 _ _ _ fact29 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact233 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-scattered» (X := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h635 : Nonempty (ℕ → ℕ) := inferInstance
  have _h636 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ fact233 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact235 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic66 _ _ Shared02.fact43 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact236 : ¬(DiscreteTopology (sp3)) :=
  have _h641 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic52 _ _ fact235 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact237 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h644 : Nonempty (ℕ → ℕ) := inferInstance
  have _h645 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact35 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact238 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact39 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact239 : BaireSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact240 : T1Space (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact75 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact241 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic77 _ _ _ _ Shared02.fact38 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic78 _ _ fact241 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
private theorem fact243 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h658 : Nonempty (ℕ → ℕ) := inferInstance
  have _h659 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic106 _ _ _ _ _ _ _ _ _ _ _ _ _ fact239 fact240 fact242 fact21 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact244 : ¬(ContractibleSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact221 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ → ℕ)))
private theorem fact245 : ¬(ContractibleSpace (sp3)) :=
  propLogic61 _ _ _ fact244 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact246 : ¬(TopologyByExample.FixedPointProperty (ℕ → ℕ)) :=
  propLogic87 _ _ _ _ Shared02.fact54 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
private theorem fact247 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic70 _ _ _ fact246 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact248 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic75 _ _ Shared02.fact38 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact249 : ¬(CompactSpace (sp3)) :=
  have _h672 : Nonempty (ℕ → ℕ) := inferInstance
  have _h673 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ fact248 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact250 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
private theorem fact251 : ¬(LocallyCompactSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact250 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℕ)))
private theorem fact252 : ¬(LocallyCompactSpace (sp3)) :=
  have _h680 : Nonempty (ℕ → ℕ) := inferInstance
  have _h681 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic70 _ _ _ fact251 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact253 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic76 _ _ Shared02.fact38 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact254 : ¬(SigmaCompactSpace (sp3)) :=
  have _h686 : Nonempty (ℕ → ℕ) := inferInstance
  have _h687 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic61 _ _ _ fact253 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact255 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic144 _ _ _ fact241 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact256 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic61 _ _ _ fact242 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact257 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact68 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
private theorem fact258 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h696 : Nonempty (ℕ → ℕ) := inferInstance
  have _h697 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ _ fact257 fact80 fact85 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact259 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact258 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact260 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic63 _ _ Shared02.fact47 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact261 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h704 : Nonempty (ℕ → ℕ) := inferInstance
  have _h705 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic133 _ _ _ _ _ _ _ _ _ _ _ _ fact257 fact260 fact80 fact25 fact85 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact262 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact263 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic8 _ _ fact225 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact264 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h712 : Nonempty (ℕ → ℕ) := inferInstance
  have _h713 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic70 _ _ _ fact263 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact265 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h716 : Nonempty (ℕ → ℕ) := inferInstance
  have _h717 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic139 _ _ _ _ _ fact34 fact94 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact266 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h720 : Nonempty (ℕ → ℕ) := inferInstance
  have _h721 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact28 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact267 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h724 : Nonempty (ℕ → ℕ) := inferInstance
  have _h725 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact54 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact268 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h728 : Nonempty (ℕ → ℕ) := inferInstance
  have _h729 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact53 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact269 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h732 : Nonempty (ℕ → ℕ) := inferInstance
  have _h733 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact52 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact270 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h736 : Nonempty (ℕ → ℕ) := inferInstance
  have _h737 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ _ _ fact51 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact271 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic29 _ _ _ fact238 fact15 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact272 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic29 _ _ _ fact260 fact102 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact273 : ¬(PreconnectedSpace (sp1)) :=
  have h745 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h745
  have _h744 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h746 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact274 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h750 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h750
  have _h749 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h751 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact275 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic50 _ _ _ fact5 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact276 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact277 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic56 _ _ _ fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact278 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact277 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact279 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic56 _ _ _ fact18 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact280 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic56 _ _ _ fact21 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact281 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic56 _ _ _ fact23 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact282 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact29 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic56 _ _ _ fact31 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact284 : ¬(DiscreteTopology (sp1)) :=
  propLogic56 _ _ _ fact11 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact285 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic56 _ _ _ fact35 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact286 : ¬(ContractibleSpace (sp1)) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact287 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic8 _ _ fact273 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact288 : ¬(CompactSpace (sp1)) :=
  propLogic50 _ _ _ fact61 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact289 : LocallyCompactSpace (sp1) :=
  propLogic74 _ _ _ fact65 fact67 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact290 : SigmaCompactSpace (sp1) :=
  propLogic74 _ _ _ fact38 fact39 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact291 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic56 _ _ _ fact77 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact292 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic98 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact293 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic129 _ _ _ fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact294 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h793 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h793
  have _h792 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h794 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ fact84 fact80 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact295 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact294 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact296 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h800 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h800
  have _h799 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h801 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ fact89 fact102 fact84 fact80 fact10 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact297 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact298 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic55 _ _ _ fact92 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact299 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact168 Shared02.fact72 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact300 : SecondCountableTopology (sp1) :=
  propLogic74 _ _ _ fact299 fact25 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact301 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic56 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h814 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h807 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact300 fact301 h814
  exact h807
private theorem fact303 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic56 _ _ _ fact54 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact304 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact53 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact305 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact52 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact306 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ fact51 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact307 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic74 _ _ _ fact100 fact15 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact308 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic74 _ _ _ fact89 fact102 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact309 : ¬(PreconnectedSpace (sp7)) :=
  have h829 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h829
  have _h828 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h829
    exact (inferInstance))
  have _h830 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact310 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have h834 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h834
  have _h833 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h834
    exact (inferInstance))
  have _h835 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact311 : LocallyConnectedSpace (sp7) :=
  propLogic65 _ _ _ Shared02.fact62 fact16 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact312 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic7 _ _ fact309 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact313 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic62 _ _ _ fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact314 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic8 _ _ fact313 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact315 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic62 _ _ _ fact18 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact316 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic62 _ _ _ fact21 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact317 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic62 _ _ _ fact23 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ fact29 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact319 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic62 _ _ _ fact31 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact320 : ¬(DiscreteTopology (sp7)) :=
  propLogic62 _ _ _ fact11 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact321 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic62 _ _ _ fact35 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact322 : ¬(ContractibleSpace (sp7)) :=
  propLogic7 _ _ fact310 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact323 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic8 _ _ fact309 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact324 : ¬(CompactSpace (sp7)) :=
  propLogic61 _ _ _ Shared02.fact38 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact325 : LocallyCompactSpace (sp7) :=
  propLogic65 _ _ _ Shared02.fact63 fact67 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact326 : SigmaCompactSpace (sp7) :=
  propLogic65 _ _ _ Shared02.fact73 fact39 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact327 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic61 _ _ _ Shared02.fact64 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact328 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic144 _ _ _ Shared02.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact329 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have h875 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h875
  have _h874 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h875
    exact (inferInstance))
  have _h876 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact68 fact80 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact330 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact329 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact331 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have h882 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h882
  have _h881 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h882
    exact (inferInstance))
  have _h883 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact47 fact102 Shared02.fact68 fact80 fact10 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact332 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic7 _ _ fact330 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact333 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic70 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact334 : SecondCountableTopology (sp7) :=
  propLogic65 _ _ _ Shared02.fact72 fact25 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact335 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic62 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h894 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h889 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact334 fact335 h894
  exact h889
private theorem fact337 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic62 _ _ _ fact54 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact338 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ fact53 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact339 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ fact52 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact340 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ fact51 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact341 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic65 _ _ _ Shared02.fact39 fact15 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact342 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic65 _ _ _ Shared02.fact47 fact102 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact343 : ¬(PreconnectedSpace (sp5)) :=
  have h909 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h909
  have _h908 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h909
    exact (inferInstance))
  have _h910 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact344 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h914 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h914
  have _h913 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h914
    exact (inferInstance))
  have _h915 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact345 : LocallyConnectedSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact95 fact16 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact346 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact343 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact347 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic56 _ _ _ fact20 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact348 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact347 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact349 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic56 _ _ _ fact18 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact350 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic56 _ _ _ fact21 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact351 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic56 _ _ _ fact23 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact352 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact29 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact353 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic56 _ _ _ fact31 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact354 : ¬(DiscreteTopology (sp5)) :=
  propLogic56 _ _ _ fact11 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact355 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic56 _ _ _ fact35 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact356 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact344 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact357 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact343 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact358 : CompactSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact73 fact34 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact359 : LocallyCompactSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact94 fact67 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact360 : SigmaCompactSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact103 fact39 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact361 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact362 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic129 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact363 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h955 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h955
  have _h954 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h955
    exact (inferInstance))
  have _h956 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact97 fact80 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact364 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact363 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact365 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have h962 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h962
  have _h961 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h962
    exact (inferInstance))
  have _h963 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact102 fact102 Shared03.fact97 fact80 fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact366 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact364 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact367 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact368 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic84 _ _ _ _ _ Shared03.fact73 fact34 fact94 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact369 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic56 _ _ _ fact28 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact370 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic56 _ _ _ fact54 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact371 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact53 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact372 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact52 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact373 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ fact51 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact374 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact70 fact15 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact375 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic74 _ _ _ Shared03.fact102 fact102 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact376 : ¬(PreconnectedSpace (sp9)) :=
  have _h986 : Nonempty (ℕ → unitInterval) := inferInstance
  have h988 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h988
  have _h987 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact377 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h991 : Nonempty (ℕ → unitInterval) := inferInstance
  have h993 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h993
  have _h992 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact378 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic123 _ _ _ fact5 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact379 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic7 _ _ fact376 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact380 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
private theorem fact381 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic121 _ _ _ fact380 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact382 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic8 _ _ fact381 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact383 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact189 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact384 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic121 _ _ _ fact383 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact385 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact188 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact386 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic121 _ _ _ fact385 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact387 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact190 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact388 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic121 _ _ _ fact387 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact389 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact192 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic121 _ _ _ fact389 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact391 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic66 _ _ Shared01.fact172 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact392 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic121 _ _ _ fact391 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact393 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic66 _ _ Shared01.fact172 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact394 : ¬(DiscreteTopology (sp9)) :=
  propLogic121 _ _ _ fact393 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact395 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact383 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact396 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic121 _ _ _ fact395 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact397 : ¬(ContractibleSpace (sp9)) :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact398 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic8 _ _ fact376 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact399 : ¬(CompactSpace (sp9)) :=
  propLogic123 _ _ _ fact61 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact400 : RegularSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact154 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact401 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic64 _ _ Shared01.fact151 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
private theorem fact402 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic1 _ _ _ fact400 fact401 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → unitInterval)))
private theorem fact403 : LocallyCompactSpace (sp9) :=
  propLogic120 _ _ _ fact402 fact65 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact404 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic64 _ _ Shared01.fact151 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact405 : SigmaCompactSpace (sp9) :=
  propLogic120 _ _ _ fact404 fact38 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact406 : T2Space (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact170 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact407 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact157 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact408 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact409 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact410 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic21 _ _ _ _ _ fact406 fact408 fact404 fact409 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact411 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic121 _ _ _ fact410 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact412 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic124 _ _ _ fact292 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact413 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic197 _ _ _ Shared01.fact177 Shared01.fact161 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact414 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h1064 : Nonempty (ℕ → unitInterval) := inferInstance
  have h1066 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1066
  have _h1065 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic198 _ _ _ fact413 fact5 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact415 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic7 _ _ fact414 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact416 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
private theorem fact417 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h1073 : Nonempty (ℕ → Bool) := inferInstance
  propLogic97 _ _ _ _ _ _ fact155 fact167 fact168 fact46 fact161 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact418 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic29 _ _ _ fact417 Shared02.fact49 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact419 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic36 _ _ _ fact416 fact418 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact420 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic7 _ _ fact415 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact421 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact422 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic153 _ _ _ fact421 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact423 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact185 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact424 : SecondCountableTopology (sp9) :=
  propLogic120 _ _ _ fact423 fact299 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact425 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
private theorem fact426 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic121 _ _ _ fact425 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h1088 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h1081 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact424 fact426 h1088
  exact h1081
private theorem fact428 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact153 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact429 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact428 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact430 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact429 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact431 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact432 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ _ _ fact423 fact430 fact431 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact433 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic18 _ _ _ _ fact423 fact400 fact432 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact434 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact433 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact435 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic121 _ _ _ fact434 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact436 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic121 _ _ _ fact433 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact437 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic121 _ _ _ fact432 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact438 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic121 _ _ _ fact431 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact439 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic120 _ _ _ fact407 fact100 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact440 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact186 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact441 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic120 _ _ _ fact440 fact89 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact442 : ¬(PreconnectedSpace (sp8)) :=
  have _h1116 : Nonempty (ℕ → unitInterval) := inferInstance
  have h1118 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1118
  have _h1117 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact443 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h1121 : Nonempty (ℕ → unitInterval) := inferInstance
  have h1123 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1123
  have _h1122 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact444 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic61 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact445 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic123 _ _ _ fact444 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact446 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic7 _ _ fact442 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact447 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic121 _ _ _ fact380 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact448 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic8 _ _ fact447 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact449 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic121 _ _ _ fact383 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact450 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic121 _ _ _ fact385 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact451 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic121 _ _ _ fact387 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact452 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic121 _ _ _ fact389 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact453 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic121 _ _ _ fact391 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact454 : ¬(DiscreteTopology (sp8)) :=
  propLogic121 _ _ _ fact393 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact455 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic121 _ _ _ fact395 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact456 : ¬(ContractibleSpace (sp8)) :=
  propLogic7 _ _ fact443 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact457 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic8 _ _ fact442 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact458 : CompactSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact151 («conditional_rule.countable-power-compact» (X := (unitInterval)))
private theorem fact459 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact155 Shared03.fact73 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact460 : CompactSpace (sp8) :=
  propLogic120 _ _ _ fact458 fact459 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact461 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact64 Shared03.fact94 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact462 : LocallyCompactSpace (sp8) :=
  propLogic120 _ _ _ fact402 fact461 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact463 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact37 Shared03.fact103 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact464 : SigmaCompactSpace (sp8) :=
  propLogic120 _ _ _ fact404 fact463 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact465 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic121 _ _ _ fact410 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact466 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic98 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact467 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic124 _ _ _ fact466 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact468 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h1174 : Nonempty (ℕ → unitInterval) := inferInstance
  have h1176 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h1176
  have _h1175 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic198 _ _ _ fact413 fact444 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact469 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact468 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact470 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic29 _ _ _ fact417 Shared03.fact82 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact471 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic36 _ _ _ fact416 fact470 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact472 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic7 _ _ fact469 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact473 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic153 _ _ _ fact421 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact474 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
private theorem fact475 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic220 _ _ _ _ _ fact458 fact459 fact474 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact476 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic121 _ _ _ fact425 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact477 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic121 _ _ _ fact434 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact478 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic121 _ _ _ fact433 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact479 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic121 _ _ _ fact432 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact480 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic121 _ _ _ fact431 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact481 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact70 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact482 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic120 _ _ _ fact407 fact481 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact483 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact88 Shared03.fact102 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
private theorem fact484 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic120 _ _ _ fact440 fact483 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact485 : ¬(PreconnectedSpace (sp10)) :=
  have h1210 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1210
  have _h1209 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1210
    exact (inferInstance))
  have _h1211 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact486 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h1215 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1215
  have _h1214 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1215
    exact (inferInstance))
  have _h1216 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact487 : LocallyConnectedSpace (sp10) :=
  propLogic74 _ _ _ Shared03.fact95 fact413 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact488 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic7 _ _ fact485 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact489 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic56 _ _ _ fact380 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact490 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic8 _ _ fact489 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact491 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic56 _ _ _ fact383 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact492 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic56 _ _ _ fact385 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact493 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic56 _ _ _ fact387 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic56 _ _ _ fact389 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact495 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic56 _ _ _ fact391 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact496 : ¬(DiscreteTopology (sp10)) :=
  propLogic56 _ _ _ fact393 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact497 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic56 _ _ _ fact395 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact498 : ¬(ContractibleSpace (sp10)) :=
  propLogic7 _ _ fact486 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact499 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic8 _ _ fact485 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact500 : CompactSpace (sp10) :=
  propLogic74 _ _ _ Shared03.fact73 fact458 («conditional_rule.sum-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact501 : LocallyCompactSpace (sp10) :=
  propLogic74 _ _ _ Shared03.fact94 fact402 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact502 : SigmaCompactSpace (sp10) :=
  propLogic74 _ _ _ Shared03.fact103 fact404 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact503 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic50 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact504 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic129 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact505 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h1256 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1256
  have _h1255 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1256
    exact (inferInstance))
  have _h1257 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic168 _ _ _ _ _ Shared03.fact97 fact385 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact506 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic7 _ _ fact505 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact507 : TopologyByExample.CountableDenseHomogeneousSpace (sp10) :=
  propLogic1 _ _ _ Shared03.fact82 fact416 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact508 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic7 _ _ fact506 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact509 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic53 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact510 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  propLogic84 _ _ _ _ _ Shared03.fact73 fact458 fact474 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact511 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic56 _ _ _ fact425 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact512 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic56 _ _ _ fact434 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact513 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic56 _ _ _ fact433 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact514 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic56 _ _ _ fact432 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact515 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic56 _ _ _ fact431 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact516 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic74 _ _ _ Shared03.fact70 fact407 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact517 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic74 _ _ _ Shared03.fact102 fact440 («conditional_rule.sum-separable» (X := (Bool)) (Y := (ℕ → unitInterval)))
-- 0000000000000000110000000000000: product(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact1, fact3, fact6, fact13, fact14, fact19, fact22, fact24, fact30, fact32, fact33, fact36, fact56, fact58, fact60, fact62, fact68, fact40, fact78, fact82, fact86, fact87, fact90, fact91, fact93, fact95, fact96, fact55, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196608 : Nat).testBit i.val) :=
  Core.mk_realises 196608 (dec_false fact1) (dec_false fact3) (dec_false fact6) (dec_false fact13) (dec_false fact14) (dec_false fact19) (dec_false fact22) (dec_false fact24) (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_false fact36) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_true fact68) (dec_true fact40) (dec_false fact78) (dec_false fact82) (dec_false fact86) (dec_false fact87) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact96) (dec_false fact55) (dec_false fact97) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196608 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact101, fact103⟩, realises16⟩
-- 0010000000000000110000000000000: product(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact120, fact121, fact122, fact123, fact124, fact116, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact119, fact134, fact135, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196612 : Nat).testBit i.val) :=
  Core.mk_realises 196612 (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_true fact116) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact119) (dec_false fact134) (dec_false fact135) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196612 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact137, fact138⟩, realises17⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact139, fact140, fact141, fact142, fact144, fact145, fact146, fact147, fact148, fact150, fact151, fact152, fact143, fact153, fact154, fact156, fact157, fact158, fact159, fact162, fact163, fact164, fact165, fact166, fact170, fact171, fact172, fact173, fact174, fact175, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact143) (dec_false fact153) (dec_false fact154) (dec_true fact156) (dec_true fact157) (dec_true fact158) (dec_false fact159) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact177, fact178⟩, realises18⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact195, fact196, fact197, fact198, fact199, fact191, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact194, fact209, fact210, fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_true fact191) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact194) (dec_false fact209) (dec_false fact210) (dec_false fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact212, fact213⟩, realises19⟩
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨fact80, fact214, fact16, fact215, fact216, fact18, fact21, fact23, fact29, fact31, fact11, fact35, fact20, fact76, fact79, fact34, fact67, fact39, fact77, fact81, fact85, fact217, fact10, fact218, fact92, fact94, fact28, fact54, fact53, fact52, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true fact80) (dec_true fact214) (dec_true fact16) (dec_false fact215) (dec_false fact216) (dec_false fact18) (dec_false fact21) (dec_false fact23) (dec_false fact29) (dec_false fact31) (dec_false fact11) (dec_false fact35) (dec_false fact20) (dec_true fact76) (dec_true fact79) (dec_true fact34) (dec_true fact67) (dec_true fact39) (dec_false fact77) (dec_false fact81) (dec_false fact85) (dec_false fact217) (dec_false fact10) (dec_false fact218) (dec_false fact92) (dec_false fact94) (dec_false fact28) (dec_false fact54) (dec_false fact53) (dec_false fact52) (dec_false fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨fact15, fact102⟩, realises20⟩
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact220, fact222, fact224, fact227, fact228, fact229, fact230, fact231, fact232, fact234, fact236, fact237, fact243, fact245, fact247, fact249, fact252, fact254, fact255, fact256, fact258, fact259, fact261, fact262, fact264, fact265, fact266, fact267, fact268, fact269, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false fact220) (dec_false fact222) (dec_false fact224) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact237) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact249) (dec_false fact252) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact258) (dec_false fact259) (dec_false fact261) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact271, fact272⟩, realises21⟩
-- 0000000000000000110100000000000: sum(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact273, fact274, fact275, fact276, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact277, fact286, fact287, fact288, fact289, fact290, fact291, fact293, fact294, fact295, fact296, fact297, fact298, fact302, fact301, fact303, fact304, fact305, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720896 : Nat).testBit i.val) :=
  Core.mk_realises 720896 (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact277) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact302) (dec_false fact301) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720896 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact307, fact308⟩, realises31⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact309, fact310, fact311, fact312, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact313, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact336, fact335, fact337, fact338, fact339, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact313) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact336) (dec_false fact335) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact341, fact342⟩, realises32⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact343, fact344, fact345, fact346, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact347, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact347) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact374, fact375⟩, realises34⟩
-- 0000000000000000110100100000000: sum(hilbert-cube, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) := ⟨fact376, fact377, fact378, fact379, fact382, fact384, fact386, fact388, fact390, fact392, fact394, fact396, fact381, fact397, fact398, fact399, fact403, fact405, fact411, fact412, fact414, fact415, fact419, fact420, fact422, fact427, fact426, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  Core.mk_realises 4915200 (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact382) (dec_false fact384) (dec_false fact386) (dec_false fact388) (dec_false fact390) (dec_false fact392) (dec_false fact394) (dec_false fact396) (dec_false fact381) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact403) (dec_true fact405) (dec_false fact411) (dec_true fact412) (dec_false fact414) (dec_false fact415) (dec_true fact419) (dec_false fact420) (dec_false fact422) (dec_false fact427) (dec_false fact426) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact439, fact441⟩, realises42⟩
-- 0000000000000001110100100000000: sum(hilbert-cube, sum(cantor-set, finite-discrete))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) := ⟨fact442, fact443, fact445, fact446, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact447, fact456, fact457, fact460, fact462, fact464, fact465, fact467, fact468, fact469, fact471, fact472, fact473, fact475, fact476, fact477, fact478, fact479, fact480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  Core.mk_realises 4947968 (dec_false fact442) (dec_false fact443) (dec_false fact445) (dec_false fact446) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact447) (dec_false fact456) (dec_false fact457) (dec_true fact460) (dec_true fact462) (dec_true fact464) (dec_false fact465) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), inferInstance, ⟨fact482, fact484⟩, realises44⟩
-- 0010000000000001110100100000000: sum(finite-discrete, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact485, fact486, fact487, fact488, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact489, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  Core.mk_realises 4947972 (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_false fact488) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact489) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_true fact501) (dec_true fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact516, fact517⟩, realises45⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
