/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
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
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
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
private theorem fact0 : ¬(PreconnectedSpace (sp0)) :=
  have h3 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h3
  have _h2 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h4 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic53 _ _ _ Shared03.fact326 («conditional_rule.product-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have h8 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h8
  have _h7 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h9 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic53 _ _ _ Shared03.fact327 («conditional_rule.product-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp0)) :=
  have h13 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h13
  have _h12 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h14 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic53 _ _ _ Shared03.fact351 («conditional_rule.product-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3 : ¬(Subsingleton ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ Shared03.fact339 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
private theorem fact5 : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6 : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic109 _ _ _ fact3 fact6 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact9 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
private theorem fact10 : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
private theorem fact11 : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic34 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact12 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic25 _ _ _ fact11 fact5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact13 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h32 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h32
  have _h31 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h33 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact14 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
private theorem fact15 : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact16 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h39 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h39
  have _h38 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h40 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact17 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp0)) :=
  have h46 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h46
  have _h45 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h47 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact19 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
private theorem fact20 : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
private theorem fact21 : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact22 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
private theorem fact23 : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic97 _ _ _ _ fact19 fact21 fact22 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact24 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h55 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h55
  have _h54 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h56 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact23 («conditional_rule.product-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact25 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic63 _ _ _ fact21 fact15 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact26 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h62 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h62
  have _h61 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h63 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact25 («conditional_rule.product-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact27 : ¬(DiscreteTopology (sp0)) :=
  have _h66 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic44 _ _ Shared03.fact339 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact28 : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
private theorem fact29 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic50 _ _ _ _ fact28 fact20 fact15 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact30 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h72 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h72
  have _h71 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h73 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact29 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact31 : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact32 : SigmaCompactSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact362 fact31 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact33 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic51 _ _ _ Shared03.fact344 Shared02.fact36 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact34 : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact35 : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact36 : RegularSpace (sp0) :=
  propLogic13 _ _ _ fact33 fact35 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact37 : T1Space (sp0) :=
  propLogic13 _ _ _ Shared03.fact363 fact21 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact38 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact39 : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact40 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
private theorem fact41 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic71 _ _ _ _ fact19 fact39 fact40 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact42 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic69 _ _ _ _ fact19 fact35 fact41 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact43 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact44 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h102 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h102
  have _h101 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h103 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact43 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact45 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic70 _ _ _ _ _ fact32 fact36 fact37 fact44 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact46 : ¬(ContractibleSpace (sp0)) :=
  propLogic53 _ _ _ Shared03.fact328 («conditional_rule.product-contractible» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact47 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic110 _ _ _ Shared03.fact340 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact48 : ¬(CompactSpace (sp0)) :=
  have h112 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h112
  have _h111 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h113 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic53 _ _ _ Shared03.fact323 («conditional_rule.product-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact49 : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact50 : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic13 _ _ _ fact35 fact49 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact51 : LocallyCompactSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact349 fact50 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact52 : BaireSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact53 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
private theorem fact54 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic62 _ _ _ _ _ fact20 fact52 fact31 fact53 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact55 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic54 _ _ _ Shared03.fact357 fact54 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact56 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
private theorem fact57 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact58 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic29 _ _ _ _ fact57 fact21 fact6 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic55 _ _ _ fact58 («conditional_rule.product-has-isolated-point» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
private theorem fact61 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h135 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h135
  have _h134 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h136 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact365 fact57 fact60 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact62 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have h142 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h142
  have _h141 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h143 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact365 Shared03.fact360 fact57 fact19 fact60 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact65 : ¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_rigidSpace
private theorem fact66 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h149 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h149
  have _h148 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h150 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact65 («conditional_rule.product-rigid-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h154 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * - 
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h153 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) fact19 fact22 h154
  exact h153
private theorem fact68 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h156 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h156
  have _h155 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h157 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic213 _ _ _ _ _ fact28 fact67 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact69 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h161 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h161
  have _h160 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h162 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact70 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h166 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h166
  have _h165 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h167 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact42 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact71 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h171 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h171
  have _h170 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h172 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact41 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact72 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h176 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h176
  have _h175 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h177 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact40 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact73 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact325 fact9 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact74 : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact75 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic13 _ _ _ Shared03.fact360 fact74 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : ¬(PreconnectedSpace (sp6)) :=
  have h187 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h187
  have _h186 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h187
    exact (inferInstance))
  have _h188 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact11 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact77 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have h192 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h192
  have _h191 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h192
    exact (inferInstance))
  have _h193 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact13 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : LocallyConnectedSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact347 fact10 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact79 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic130 _ _ _ Shared03.fact10 fact6 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact80 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact81 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have h203 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h203
  have _h202 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h203
    exact (inferInstance))
  have _h204 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact82 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have h208 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h208
  have _h207 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h208
    exact (inferInstance))
  have _h209 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact83 : ¬(TotallySeparatedSpace (sp6)) :=
  have h213 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h213
  have _h212 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h213
    exact (inferInstance))
  have _h214 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h218 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h218
  have _h217 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h218
    exact (inferInstance))
  have _h219 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact23 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact85 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have h223 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h223
  have _h222 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h223
    exact (inferInstance))
  have _h224 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact25 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact86 : ¬(DiscreteTopology (sp6)) :=
  have h228 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h228
  have _h227 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h228
    exact (inferInstance))
  propLogic44 _ _ fact5 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact87 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have h232 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h232
  have _h231 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h232
    exact (inferInstance))
  have _h233 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact29 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact88 : SigmaCompactSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact361 fact31 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact89 : RegularSpace (sp6) :=
  propLogic39 _ _ _ Shared02.fact36 fact35 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact90 : T1Space (sp6) :=
  propLogic39 _ _ _ Shared03.fact30 fact21 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact91 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have h244 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h244
  have _h243 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h244
    exact (inferInstance))
  have _h245 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact43 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact92 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic70 _ _ _ _ _ fact88 fact89 fact90 fact91 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact93 : ¬(ContractibleSpace (sp6)) :=
  propLogic45 _ _ _ Shared02.fact12 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic47 _ _ _ Shared03.fact35 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact95 : ¬(CompactSpace (sp6)) :=
  have h254 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h254
  have _h253 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h254
    exact (inferInstance))
  have _h255 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact2 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact96 : LocallyCompactSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact348 fact50 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic46 _ _ _ Shared03.fact402 fact54 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact98 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic40 _ _ _ fact58 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have h265 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h265
  have _h264 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h265
    exact (inferInstance))
  have _h266 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact40 fact57 fact60 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have h272 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h272
  have _h271 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h272
    exact (inferInstance))
  have _h273 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact40 Shared03.fact17 fact57 fact19 fact60 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact103 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have h279 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h279
  have _h278 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h279
    exact (inferInstance))
  have _h280 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic47 _ _ _ Shared02.fact37 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have h284 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h284
  have _h283 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h284
    exact (inferInstance))
  have _h285 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic93 _ _ _ _ _ fact28 fact67 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact105 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have h289 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h289
  have _h288 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h289
    exact (inferInstance))
  have _h290 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact106 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  have h294 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h294
  have _h293 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h294
    exact (inferInstance))
  have _h295 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact42 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact107 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  have h299 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h299
  have _h298 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h299
    exact (inferInstance))
  have _h300 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact41 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  have h304 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h304
  have _h303 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h304
    exact (inferInstance))
  have _h305 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact40 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact109 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact4 fact9 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic39 _ _ _ Shared03.fact17 fact74 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : ¬(PreconnectedSpace (sp2)) :=
  have _h312 : Nonempty (ℕ → Bool) := inferInstance
  have _h313 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h316 : Nonempty (ℕ → Bool) := inferInstance
  have _h317 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact113 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic45 _ _ _ Shared03.fact350 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact114 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact115 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic40 _ _ _ fact14 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact116 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact117 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic40 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic40 _ _ _ fact15 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact119 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic40 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact120 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic40 _ _ _ fact23 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact121 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic45 _ _ _ Shared02.fact226 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact122 : ¬(DiscreteTopology (sp2)) :=
  propLogic45 _ _ _ Shared03.fact334 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact123 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic40 _ _ _ fact29 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact124 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact112 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact125 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact126 : CompactSpace (sp2) :=
  propLogic51 _ _ _ Shared03.fact329 fact28 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : LocallyCompactSpace (sp2) :=
  propLogic51 _ _ _ Shared03.fact346 fact50 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact128 : SigmaCompactSpace (sp2) :=
  propLogic51 _ _ _ Shared03.fact354 fact31 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact129 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic45 _ _ _ Shared03.fact356 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact130 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic46 _ _ _ Shared03.fact335 fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact131 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h356 : Nonempty (ℕ → Bool) := inferInstance
  have _h357 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact364 fact57 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact132 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact133 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h362 : Nonempty (ℕ → Bool) := inferInstance
  have _h363 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact359 fact74 Shared03.fact364 fact57 fact4 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact134 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact135 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic47 _ _ _ Shared02.fact265 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact136 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic216 _ _ _ _ _ Shared03.fact329 fact28 fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact138 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic40 _ _ _ fact43 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact139 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic40 _ _ _ fact42 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact140 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic40 _ _ _ fact41 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact141 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic40 _ _ _ fact40 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact142 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic51 _ _ _ Shared03.fact324 fact9 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact143 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic51 _ _ _ Shared03.fact359 fact74 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact144 : ¬(PreconnectedSpace (sp4)) :=
  have h387 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h387
  have _h386 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h387
    exact (inferInstance))
  have _h388 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic53 _ _ _ Shared03.fact67 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact145 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h392 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h392
  have _h391 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h392
    exact (inferInstance))
  have _h393 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic53 _ _ _ Shared03.fact68 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact146 : LocallyConnectedSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact83 fact10 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact147 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic109 _ _ _ Shared03.fact66 fact6 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact148 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h403 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h403
  have _h402 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h403
    exact (inferInstance))
  have _h404 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact150 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h408 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h408
  have _h407 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h408
    exact (inferInstance))
  have _h409 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact151 : ¬(TotallySeparatedSpace (sp4)) :=
  have h413 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h413
  have _h412 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h413
    exact (inferInstance))
  have _h414 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h418 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h418
  have _h417 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h418
    exact (inferInstance))
  have _h419 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact23 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact153 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h423 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h423
  have _h422 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h423
    exact (inferInstance))
  have _h424 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic55 _ _ _ fact25 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact154 : ¬(DiscreteTopology (sp4)) :=
  have h428 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h428
  have _h427 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h428
    exact (inferInstance))
  propLogic44 _ _ fact5 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact155 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h432 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h432
  have _h431 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h432
    exact (inferInstance))
  have _h433 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact29 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact156 : SigmaCompactSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact91 fact31 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact157 : RegularSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact87 fact35 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact158 : T1Space (sp4) :=
  propLogic13 _ _ _ Shared03.fact94 fact21 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact159 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h444 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h444
  have _h443 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h444
    exact (inferInstance))
  have _h445 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact43 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact160 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic70 _ _ _ _ _ fact156 fact157 fact158 fact159 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact161 : ¬(ContractibleSpace (sp4)) :=
  propLogic53 _ _ _ Shared03.fact69 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact162 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic110 _ _ _ Shared03.fact76 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact163 : CompactSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact62 fact28 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact164 : LocallyCompactSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact82 fact50 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact165 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic54 _ _ _ Shared03.fact84 fact54 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact166 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic55 _ _ _ fact58 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact167 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have h462 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h462
  have _h461 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h462
    exact (inferInstance))
  have _h463 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact85 fact57 fact60 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact168 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact169 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have h469 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h469
  have _h468 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h469
    exact (inferInstance))
  have _h470 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact85 Shared03.fact90 fact57 fact19 fact60 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact170 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact168 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact171 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h476 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h476
  have _h475 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h476
    exact (inferInstance))
  have _h477 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic110 _ _ _ Shared03.fact88 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact172 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h481 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h481
  have _h480 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h481
    exact (inferInstance))
  have _h482 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic213 _ _ _ _ _ fact28 fact67 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact173 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h486 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h486
  have _h485 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h486
    exact (inferInstance))
  have _h487 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact174 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have h491 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h491
  have _h490 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h491
    exact (inferInstance))
  have _h492 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact42 («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact175 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have h496 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h496
  have _h495 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h496
    exact (inferInstance))
  have _h497 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact41 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact176 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have h501 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h501
  have _h500 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h501
    exact (inferInstance))
  have _h502 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic112 _ _ _ fact40 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact177 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact59 fact9 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact178 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact90 fact74 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact179 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact180 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic185 _ _ _ _ fact9 fact74 fact14 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact181 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact183 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact184 : ¬(PreconnectedSpace (sp3)) :=
  have _h519 : Nonempty (ℕ → ℕ) := inferInstance
  have _h520 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact12 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact185 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h523 : Nonempty (ℕ → ℕ) := inferInstance
  have _h524 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact14 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact186 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h527 : Nonempty (ℕ → ℕ) := inferInstance
  have _h528 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact46 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact187 : ¬(Subsingleton (ℕ → ℕ)) :=
  propLogic5 _ _ Shared03.fact28 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact188 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic130 _ _ _ fact187 fact6 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact189 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact190 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h537 : Nonempty (ℕ → ℕ) := inferInstance
  have _h538 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact12 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact191 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h541 : Nonempty (ℕ → ℕ) := inferInstance
  have _h542 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact15 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact192 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h545 : Nonempty (ℕ → ℕ) := inferInstance
  have _h546 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact17 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h549 : Nonempty (ℕ → ℕ) := inferInstance
  have _h550 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic40 _ _ _ fact23 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact194 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h553 : Nonempty (ℕ → ℕ) := inferInstance
  have _h554 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact50 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact195 : ¬(DiscreteTopology (sp3)) :=
  have _h557 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic44 _ _ Shared03.fact28 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact196 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h560 : Nonempty (ℕ → ℕ) := inferInstance
  have _h561 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact29 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact197 : BaireSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared03.fact5 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact198 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h566 : Nonempty (ℕ → ℕ) := inferInstance
  have _h567 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic92 _ _ _ _ _ _ _ _ _ _ _ _ _ fact197 Shared03.fact31 Shared03.fact43 fact15 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact199 : ¬(ContractibleSpace (sp3)) :=
  propLogic45 _ _ _ Shared03.fact15 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact200 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic47 _ _ _ Shared03.fact36 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact201 : ¬(CompactSpace (sp3)) :=
  have _h574 : Nonempty (ℕ → ℕ) := inferInstance
  have _h575 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact3 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact202 : ¬(LocallyCompactSpace (sp3)) :=
  have _h578 : Nonempty (ℕ → ℕ) := inferInstance
  have _h579 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic47 _ _ _ Shared03.fact45 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact203 : ¬(SigmaCompactSpace (sp3)) :=
  have _h582 : Nonempty (ℕ → ℕ) := inferInstance
  have _h583 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic45 _ _ _ Shared03.fact51 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact204 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic159 _ _ _ Shared03.fact21 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic45 _ _ _ Shared03.fact43 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact206 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h590 : Nonempty (ℕ → ℕ) := inferInstance
  have _h591 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic154 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 fact57 fact60 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact207 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact206 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact208 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h596 : Nonempty (ℕ → ℕ) := inferInstance
  have _h597 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared03.fact18 fact57 fact19 fact60 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact209 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact207 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact210 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h602 : Nonempty (ℕ → ℕ) := inferInstance
  have _h603 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic47 _ _ _ Shared03.fact49 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact211 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h606 : Nonempty (ℕ → ℕ) := inferInstance
  have _h607 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic93 _ _ _ _ _ fact28 fact67 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact212 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h610 : Nonempty (ℕ → ℕ) := inferInstance
  have _h611 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact213 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h614 : Nonempty (ℕ → ℕ) := inferInstance
  have _h615 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact43 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact214 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h618 : Nonempty (ℕ → ℕ) := inferInstance
  have _h619 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact42 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact215 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h622 : Nonempty (ℕ → ℕ) := inferInstance
  have _h623 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact41 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact216 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h626 : Nonempty (ℕ → ℕ) := inferInstance
  have _h627 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic41 _ _ _ fact40 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact217 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic39 _ _ _ Shared03.fact5 fact9 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact218 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic39 _ _ _ Shared03.fact18 fact74 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact219 : ¬(PreconnectedSpace (sp1)) :=
  have h635 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h635
  have _h634 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h636 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact220 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have h640 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h640
  have _h639 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h641 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact221 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact351 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact222 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact219 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact223 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact224 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact223 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact225 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact226 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic55 _ _ _ fact15 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact227 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic55 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic55 _ _ _ fact23 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact229 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic55 _ _ _ fact25 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact230 : ¬(DiscreteTopology (sp1)) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact231 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic55 _ _ _ fact29 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact232 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact233 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact219 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact234 : ¬(CompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact235 : LocallyCompactSpace (sp1) :=
  propLogic52 _ _ _ Shared03.fact349 fact50 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact236 : SigmaCompactSpace (sp1) :=
  propLogic52 _ _ _ Shared03.fact362 fact31 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact237 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic55 _ _ _ fact54 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact238 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic150 _ _ _ Shared03.fact343 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact239 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have h681 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h681
  have _h680 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h682 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact365 fact57 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact240 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact241 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have h688 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h688
  have _h687 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  have _h689 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact360 fact74 Shared03.fact365 fact57 fact4 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact240 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact243 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic112 _ _ _ fact65 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact244 : SecondCountableTopology (sp1) :=
  propLogic52 _ _ _ Shared03.fact358 fact19 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact245 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic55 _ _ _ fact22 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h700 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h695 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact244 fact245 h700
  exact h695
private theorem fact247 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic55 _ _ _ fact43 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact248 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic55 _ _ _ fact42 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact249 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic55 _ _ _ fact41 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact250 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic55 _ _ _ fact40 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact251 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic52 _ _ _ Shared03.fact325 fact9 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact252 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic52 _ _ _ Shared03.fact360 fact74 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact253 : ¬(PreconnectedSpace (sp7)) :=
  have h715 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h715
  have _h714 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h715
    exact (inferInstance))
  have _h716 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact254 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have h720 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h720
  have _h719 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h720
    exact (inferInstance))
  have _h721 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact255 : LocallyConnectedSpace (sp7) :=
  propLogic51 _ _ _ Shared03.fact347 fact10 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact256 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact257 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic40 _ _ _ fact14 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact258 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact257 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact259 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic40 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact260 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic40 _ _ _ fact15 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact261 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic40 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ fact23 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact263 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic40 _ _ _ fact25 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact264 : ¬(DiscreteTopology (sp7)) :=
  propLogic40 _ _ _ fact5 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact265 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic40 _ _ _ fact29 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact266 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact267 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact268 : ¬(CompactSpace (sp7)) :=
  propLogic45 _ _ _ Shared03.fact2 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact269 : LocallyCompactSpace (sp7) :=
  propLogic51 _ _ _ Shared03.fact348 fact50 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact270 : SigmaCompactSpace (sp7) :=
  propLogic51 _ _ _ Shared03.fact361 fact31 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact271 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic45 _ _ _ Shared03.fact402 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact272 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic159 _ _ _ Shared03.fact342 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact273 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have h761 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h761
  have _h760 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h761
    exact (inferInstance))
  have _h762 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact40 fact57 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact274 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact273 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact275 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have h768 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h768
  have _h767 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h768
    exact (inferInstance))
  have _h769 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact17 fact74 Shared03.fact40 fact57 fact4 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact276 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact277 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic47 _ _ _ Shared02.fact37 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact278 : SecondCountableTopology (sp7) :=
  propLogic51 _ _ _ Shared03.fact24 fact19 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact279 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic40 _ _ _ fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h780 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h775 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact278 fact279 h780
  exact h775
private theorem fact281 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic40 _ _ _ fact43 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact282 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ fact42 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact283 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ fact41 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact284 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ fact40 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact285 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic51 _ _ _ Shared03.fact4 fact9 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact286 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic51 _ _ _ Shared03.fact17 fact74 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact287 : ¬(PreconnectedSpace (sp5)) :=
  have h795 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h795
  have _h794 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h795
    exact (inferInstance))
  have _h796 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact288 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h800 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h800
  have _h799 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h800
    exact (inferInstance))
  have _h801 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact289 : LocallyConnectedSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact83 fact10 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact290 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact291 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic55 _ _ _ fact14 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact292 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact293 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic55 _ _ _ fact12 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact294 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic55 _ _ _ fact15 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact295 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic55 _ _ _ fact17 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ fact23 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic55 _ _ _ fact25 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact298 : ¬(DiscreteTopology (sp5)) :=
  propLogic55 _ _ _ fact5 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact299 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic55 _ _ _ fact29 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact300 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact301 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact302 : CompactSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact62 fact28 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact303 : LocallyCompactSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact82 fact50 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact304 : SigmaCompactSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact91 fact31 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact305 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact306 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic150 _ _ _ Shared03.fact79 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact307 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h841 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h841
  have _h840 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h841
    exact (inferInstance))
  have _h842 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact85 fact57 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact308 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact307 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact309 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have h848 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h848
  have _h847 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h848
    exact (inferInstance))
  have _h849 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact90 fact74 Shared03.fact85 fact57 fact4 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact310 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact311 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic110 _ _ _ Shared03.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact312 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ Shared03.fact62 fact28 fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact313 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic55 _ _ _ fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact314 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic55 _ _ _ fact43 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact315 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ fact42 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact316 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ fact41 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact317 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ fact40 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact318 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact59 fact9 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact319 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic52 _ _ _ Shared03.fact90 fact74 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact320 : ¬(PreconnectedSpace (sp9)) :=
  have _h872 : Nonempty (ℕ → unitInterval) := inferInstance
  have h874 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h874
  have _h873 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact321 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h877 : Nonempty (ℕ → unitInterval) := inferInstance
  have h879 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h879
  have _h878 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact322 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic145 _ _ _ Shared03.fact351 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact323 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact324 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic144 _ _ _ Shared03.fact129 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact325 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact326 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact149 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact327 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact160 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact328 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact162 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact165 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact330 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact152 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact331 : ¬(DiscreteTopology (sp9)) :=
  propLogic144 _ _ _ Shared03.fact127 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact332 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact150 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact333 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact321 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact334 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact320 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact335 : ¬(CompactSpace (sp9)) :=
  propLogic145 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact336 : LocallyCompactSpace (sp9) :=
  propLogic143 _ _ _ Shared03.fact134 Shared03.fact349 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact337 : SigmaCompactSpace (sp9) :=
  propLogic143 _ _ _ Shared03.fact141 Shared03.fact362 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact338 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact142 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact339 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic146 _ _ _ Shared03.fact343 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact340 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h918 : Nonempty (ℕ → unitInterval) := inferInstance
  have h920 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h920
  have _h919 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  propLogic199 _ _ _ Shared03.fact138 Shared03.fact351 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact341 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact340 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact342 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic18 _ _ _ Shared03.fact114 Shared03.fact338 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact343 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact341 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact344 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic166 _ _ _ Shared03.fact151 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact345 : SecondCountableTopology (sp9) :=
  propLogic143 _ _ _ Shared03.fact118 Shared03.fact358 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact346 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic144 _ _ _ Shared03.fact128 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h935 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * - 
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h930 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact345 fact346 h935
  exact h930
private theorem fact348 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact124 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact349 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact123 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact350 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact120 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact351 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic144 _ _ _ Shared03.fact119 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact352 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic143 _ _ _ Shared03.fact103 Shared03.fact325 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact353 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic143 _ _ _ Shared03.fact154 Shared03.fact360 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact354 : ¬(PreconnectedSpace (sp8)) :=
  have _h949 : Nonempty (ℕ → unitInterval) := inferInstance
  have h951 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h951
  have _h950 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact355 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h954 : Nonempty (ℕ → unitInterval) := inferInstance
  have h956 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h956
  have _h955 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact356 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic145 _ _ _ Shared02.fact324 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact357 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact358 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic144 _ _ _ Shared03.fact129 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact359 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact360 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact149 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact361 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact160 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact362 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact162 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact363 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact165 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact364 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact152 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact365 : ¬(DiscreteTopology (sp8)) :=
  propLogic144 _ _ _ Shared03.fact127 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact366 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact150 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact367 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact355 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact368 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact354 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact369 : CompactSpace (sp8) :=
  propLogic143 _ _ _ Shared03.fact106 Shared02.fact315 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact370 : LocallyCompactSpace (sp8) :=
  propLogic143 _ _ _ Shared03.fact134 Shared02.fact323 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact371 : SigmaCompactSpace (sp8) :=
  propLogic143 _ _ _ Shared03.fact141 Shared02.fact327 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact372 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact142 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact373 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic146 _ _ _ Shared02.fact320 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact374 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h995 : Nonempty (ℕ → unitInterval) := inferInstance
  have h997 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h997
  have _h996 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  propLogic199 _ _ _ Shared03.fact138 Shared02.fact324 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact375 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact374 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact376 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic18 _ _ _ Shared03.fact114 Shared02.fact317 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact377 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact375 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact378 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic166 _ _ _ Shared03.fact151 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact379 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic218 _ _ _ _ _ Shared03.fact106 Shared02.fact315 Shared03.fact132 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact380 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic144 _ _ _ Shared03.fact128 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact381 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact124 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact382 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact123 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact383 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact120 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact384 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic144 _ _ _ Shared03.fact119 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact385 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic143 _ _ _ Shared03.fact103 Shared02.fact316 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact386 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic143 _ _ _ Shared03.fact154 Shared02.fact325 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact387 : ¬(PreconnectedSpace (sp10)) :=
  have h1025 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1025
  have _h1024 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1025
    exact (inferInstance))
  have _h1026 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact388 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have h1030 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1030
  have _h1029 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1030
    exact (inferInstance))
  have _h1031 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic107 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact389 : LocallyConnectedSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact83 Shared03.fact138 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact390 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact391 : ¬(TopologyByExample.HasCountableDispersionSet (sp10)) :=
  propLogic55 _ _ _ Shared03.fact129 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact392 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact391 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp10)))
private theorem fact393 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact149 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact394 : ¬(TotallyDisconnectedSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact160 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact395 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact162 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact165 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact397 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact152 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact398 : ¬(DiscreteTopology (sp10)) :=
  propLogic55 _ _ _ Shared03.fact127 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact399 : ¬(TopologyByExample.PunctiformSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact150 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact400 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact401 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact387 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact402 : CompactSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact62 Shared03.fact106 («conditional_rule.sum-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact403 : LocallyCompactSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact82 Shared03.fact134 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact404 : SigmaCompactSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact91 Shared03.fact141 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact405 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic53 _ _ _ Shared03.fact84 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact406 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic150 _ _ _ Shared03.fact79 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact407 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have h1071 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1071
  have _h1070 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1071
    exact (inferInstance))
  have _h1072 : Nonempty (ℕ → unitInterval) := inferInstance
  propLogic174 _ _ _ _ _ Shared03.fact85 Shared03.fact160 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact408 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact409 : TopologyByExample.CountableDenseHomogeneousSpace (sp10) :=
  propLogic13 _ _ _ Shared03.fact71 Shared03.fact114 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact410 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact408 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact411 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic110 _ _ _ Shared03.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact412 : ¬(∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ Shared03.fact62 Shared03.fact106 Shared03.fact132 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact413 : ¬(TopologyByExample.EmbeddableInRealLine (sp10)) :=
  propLogic55 _ _ _ Shared03.fact128 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact414 : ¬(TopologyByExample.DimAtMostOneSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact124 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact415 : ¬(TopologyByExample.FiniteDimensionalSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact123 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact416 : ¬(TopologyByExample.CountableDimensionalSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact120 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact417 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10)) :=
  propLogic55 _ _ _ Shared03.fact119 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact418 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact59 Shared03.fact103 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact419 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact90 Shared03.fact154 («conditional_rule.sum-separable» (X := (Bool)) (Y := (ℕ → unitInterval)))
-- 0000000000000000110000000000000: product(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact0, fact1, fact2, fact7, fact8, fact13, fact16, fact18, fact24, fact26, fact27, fact30, fact45, fact46, fact47, fact48, fact51, fact32, fact55, fact59, fact61, fact62, fact63, fact64, fact66, fact68, fact69, fact44, fact70, fact71, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196608 : Nat).testBit i.val) :=
  Core.mk_realises 196608 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact7) (dec_false fact8) (dec_false fact13) (dec_false fact16) (dec_false fact18) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_false fact30) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact51) (dec_true fact32) (dec_false fact55) (dec_false fact59) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_false fact69) (dec_false fact44) (dec_false fact70) (dec_false fact71) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196608 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact73, fact75⟩, realises16⟩
-- 0010000000000000110000000000000: product(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact92, fact93, fact94, fact95, fact96, fact88, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact91, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196612 : Nat).testBit i.val) :=
  Core.mk_realises 196612 (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_true fact88) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact91) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196612 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact109, fact110⟩, realises17⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact111, fact112, fact113, fact114, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact115, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact115) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact142, fact143⟩, realises18⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact160, fact161, fact162, fact163, fact164, fact156, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact159, fact174, fact175, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_true fact164) (dec_true fact156) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact159) (dec_false fact174) (dec_false fact175) (dec_false fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact177, fact178⟩, realises19⟩
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨fact57, fact179, fact10, fact180, fact181, fact12, fact15, fact17, fact23, fact25, fact5, fact29, fact14, fact53, fact56, fact28, fact50, fact31, fact54, fact58, fact60, fact182, fact4, fact183, fact65, fact67, fact22, fact43, fact42, fact41, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true fact57) (dec_true fact179) (dec_true fact10) (dec_false fact180) (dec_false fact181) (dec_false fact12) (dec_false fact15) (dec_false fact17) (dec_false fact23) (dec_false fact25) (dec_false fact5) (dec_false fact29) (dec_false fact14) (dec_true fact53) (dec_true fact56) (dec_true fact28) (dec_true fact50) (dec_true fact31) (dec_false fact54) (dec_false fact58) (dec_false fact60) (dec_false fact182) (dec_false fact4) (dec_false fact183) (dec_false fact65) (dec_false fact67) (dec_false fact22) (dec_false fact43) (dec_false fact42) (dec_false fact41) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨fact9, fact74⟩, realises20⟩
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact184, fact185, fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact217, fact218⟩, realises21⟩
-- 0000000000000000110100000000000: sum(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact219, fact220, fact221, fact222, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact223, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact246, fact245, fact247, fact248, fact249, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720896 : Nat).testBit i.val) :=
  Core.mk_realises 720896 (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact223) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_true fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact246) (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720896 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact251, fact252⟩, realises31⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact253, fact254, fact255, fact256, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact257, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact280, fact279, fact281, fact282, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact257) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_true fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact280) (dec_false fact279) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact285, fact286⟩, realises32⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact287, fact288, fact289, fact290, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact291, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact291) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact318, fact319⟩, realises34⟩
-- 0000000000000000110100100000000: sum(hilbert-cube, sum(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))))) := ⟨fact320, fact321, fact322, fact323, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact324, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact347, fact346, fact348, fact349, fact350, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))) = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  Core.mk_realises 4915200 (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact324) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact347) (dec_false fact346) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915200 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (ℕ))), inferInstance, ⟨fact352, fact353⟩, realises42⟩
-- 0000000000000001110100100000000: sum(hilbert-cube, sum(cantor-set, finite-discrete))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) := ⟨fact354, fact355, fact356, fact357, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact358, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  Core.mk_realises 4947968 (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact358) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), inferInstance, ⟨fact385, fact386⟩, realises44⟩
-- 0010000000000001110100100000000: sum(finite-discrete, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact387, fact388, fact389, fact390, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact391, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  Core.mk_realises 4947972 (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact391) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_true fact403) (dec_true fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact418, fact419⟩, realises45⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
