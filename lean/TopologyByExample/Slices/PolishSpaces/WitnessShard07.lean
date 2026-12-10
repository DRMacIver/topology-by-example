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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
private noncomputable abbrev sp9 := (Bool) ⊕ (ℕ → unitInterval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → Bool) := by
  have h3 : Nonempty (ℕ → Bool) := inferInstance
  exact h3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h4 : Nonempty (ℕ → Bool) := condition0
  let : Nonempty (ℕ → Bool) := h4
  have h2 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h6 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h6
private theorem fact3 : ¬(PreconnectedSpace (sp0)) :=
  have _h5 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h7 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic92 _ _ _ Shared00.fact335 («conditional_rule.product-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h10 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h11 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic92 _ _ _ Shared00.fact336 («conditional_rule.product-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact5 : ¬(LocallyConnectedSpace (sp0)) :=
  have _h14 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h15 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic92 _ _ _ Shared00.fact349 («conditional_rule.product-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6 : ¬(Subsingleton ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic5 _ _ Shared00.fact341 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))))
private theorem fact7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
private theorem fact8 : ¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact9 : ¬(Subsingleton TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact10 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic115 _ _ _ fact6 fact9 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact11 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact12 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
private theorem fact13 : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
private theorem fact14 : LocallyPathConnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic18 _ _ _ fact12 fact13 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic12 _ _ _ fact14 fact8 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact16 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have _h32 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h33 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact15 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact17 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
private theorem fact18 : ¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact19 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have _h38 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h39 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact18 («conditional_rule.product-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact20 : ¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact18 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact21 : ¬(TotallySeparatedSpace (sp0)) :=
  have _h44 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h45 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact20 («conditional_rule.product-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact22 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.secondCountableTopology
private theorem fact23 : T2Space TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.t2Space
private theorem fact24 : T1Space TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact25 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
private theorem fact26 : ¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic80 _ _ _ _ fact22 fact24 fact25 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact27 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h52 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h53 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact26 («conditional_rule.product-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic71 _ _ _ fact24 fact18 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h58 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h59 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact28 («conditional_rule.product-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact30 : ¬(DiscreteTopology (sp0)) :=
  have _h62 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic40 _ _ Shared00.fact341 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact31 : CompactSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.compactSpace
private theorem fact32 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic23 _ _ _ fact31 fact18 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact33 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have _h67 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h68 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact32 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact34 : SigmaCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact35 : SigmaCompactSpace (sp0) :=
  propLogic9 _ _ _ Shared00.fact354 fact34 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact36 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic57 _ _ _ Shared03.fact154 Shared02.fact102 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact37 : TopologicalSpace.MetrizableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact38 : RegularSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact39 : RegularSpace (sp0) :=
  propLogic9 _ _ _ fact36 fact38 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact40 : T1Space (sp0) :=
  propLogic9 _ _ _ Shared00.fact355 fact24 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact41 : PerfectlyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact42 : CompletelyNormalSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact43 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
private theorem fact44 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic73 _ _ _ _ fact22 fact42 fact43 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact45 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic74 _ _ _ _ fact22 fact38 fact44 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact46 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact47 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have _h96 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h97 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact46 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact48 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic81 _ _ _ _ _ fact35 fact39 fact40 fact47 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp0)))
private theorem fact49 : ¬(ContractibleSpace (sp0)) :=
  propLogic92 _ _ _ Shared00.fact337 («conditional_rule.product-contractible» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact50 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic116 _ _ _ Shared00.fact342 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact51 : ¬(CompactSpace (sp0)) :=
  have _h105 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h106 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic92 _ _ _ Shared00.fact332 («conditional_rule.product-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact52 : WeaklyLocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact53 : LocallyCompactSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic9 _ _ _ fact38 fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact54 : LocallyCompactSpace (sp0) :=
  propLogic9 _ _ _ Shared00.fact348 fact53 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact55 : BaireSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact56 : ContractibleSpace TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.contractibleSpace
private theorem fact57 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic56 _ _ _ _ _ fact23 fact55 fact34 fact56 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact58 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic93 _ _ _ Shared00.fact350 fact57 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact59 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.fixedPointProperty
private theorem fact60 : PreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact61 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic29 _ _ _ _ fact60 fact24 fact9 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact62 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic94 _ _ _ fact61 («conditional_rule.product-has-isolated-point» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact63 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h127 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h128 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact356 fact60 fact63 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact66 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h133 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h134 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact356 Shared00.fact352 fact60 fact22 fact63 («conditional_rule.product-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact67 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact68 : ¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail) := TopologyByExample.HilbertCubeWithTail.not_rigidSpace
private theorem fact69 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have _h139 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h140 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact68 («conditional_rule.product-rigid-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := by
  have h144 : (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) → (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) := by
    clear * -
    let X : Type _ := TopologyByExample.HilbertCubeWithTail
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HilbertCubeWithTail := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)
  have h143 : ¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) (∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder) (SecondCountableTopology TopologyByExample.HilbertCubeWithTail) fact22 fact25 h144
  exact h143
private theorem fact71 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h145 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h146 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic215 _ _ _ _ _ fact31 fact70 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact72 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have _h149 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h150 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact25 («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact73 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have _h153 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h154 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact45 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact74 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have _h157 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h158 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact44 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact75 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have _h161 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h162 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact43 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact76 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic9 _ _ _ Shared00.fact333 fact12 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact77 : TopologicalSpace.SeparableSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic4 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact78 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic9 _ _ _ Shared00.fact352 fact77 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty ℕ := by
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  have h171 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h172
    exact (inferInstance))
  exact h171
private theorem fact80 : ¬(PreconnectedSpace (sp6)) :=
  have _h173 : Nonempty ℕ := condition79
  have _h174 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared02.fact78 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact81 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h177 : Nonempty ℕ := condition79
  have _h178 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared02.fact79 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact82 : LocallyConnectedSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact157 fact13 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact83 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic139 _ _ _ Shared02.fact77 fact9 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact84 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact85 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h187 : Nonempty ℕ := condition79
  have _h188 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact15 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact86 : ¬(TotallyDisconnectedSpace (sp6)) :=
  have _h191 : Nonempty ℕ := condition79
  have _h192 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact18 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact87 : ¬(TotallySeparatedSpace (sp6)) :=
  have _h195 : Nonempty ℕ := condition79
  have _h196 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact20 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact88 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h199 : Nonempty ℕ := condition79
  have _h200 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact26 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact89 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h203 : Nonempty ℕ := condition79
  have _h204 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact28 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact90 : ¬(DiscreteTopology (sp6)) :=
  have _h207 : Nonempty ℕ := condition79
  propLogic40 _ _ fact8 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact91 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  have _h210 : Nonempty ℕ := condition79
  have _h211 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact32 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact92 : SigmaCompactSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact178 fact34 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact93 : RegularSpace (sp6) :=
  propLogic34 _ _ _ Shared02.fact102 fact38 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact94 : T1Space (sp6) :=
  propLogic34 _ _ _ Shared03.fact109 fact24 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact95 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  have _h221 : Nonempty ℕ := condition79
  have _h222 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact46 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact96 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic81 _ _ _ _ _ fact92 fact93 fact94 fact95 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp6)))
private theorem fact97 : ¬(ContractibleSpace (sp6)) :=
  propLogic44 _ _ _ Shared02.fact80 («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic55 _ _ _ Shared02.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact99 : ¬(CompactSpace (sp6)) :=
  have _h230 : Nonempty ℕ := condition79
  have _h231 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact100 : LocallyCompactSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact158 fact53 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact101 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic53 _ _ _ Shared03.fact169 fact57 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic48 _ _ _ fact61 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact103 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h240 : Nonempty ℕ := condition79
  have _h241 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic163 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 fact60 fact63 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h246 : Nonempty ℕ := condition79
  have _h247 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic37 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 Shared03.fact116 fact60 fact22 fact63 («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact107 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  have _h252 : Nonempty ℕ := condition79
  have _h253 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic55 _ _ _ Shared02.fact103 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact108 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h256 : Nonempty ℕ := condition79
  have _h257 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic46 _ _ _ _ _ fact31 fact70 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact109 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  have _h260 : Nonempty ℕ := condition79
  have _h261 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact25 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact110 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  have _h264 : Nonempty ℕ := condition79
  have _h265 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact45 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact111 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  have _h268 : Nonempty ℕ := condition79
  have _h269 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact44 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact112 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  have _h272 : Nonempty ℕ := condition79
  have _h273 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact43 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact129 fact12 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact114 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic34 _ _ _ Shared03.fact116 fact77 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact115 : ¬(PreconnectedSpace (sp2)) :=
  have _h280 : Nonempty (ℕ → Bool) := condition0
  have _h281 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact116 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h284 : Nonempty (ℕ → Bool) := condition0
  have _h285 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact117 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact160 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact118 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact115 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact119 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic48 _ _ _ fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact120 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact119 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact121 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact15 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact122 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact18 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact123 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic48 _ _ _ fact20 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact125 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact173 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact126 : ¬(DiscreteTopology (sp2)) :=
  propLogic44 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact127 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic48 _ _ _ fact32 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact128 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact129 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact130 : CompactSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact134 fact31 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact131 : LocallyCompactSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact156 fact53 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact132 : SigmaCompactSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact164 fact34 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact133 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic44 _ _ _ Shared03.fact166 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact134 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic53 _ _ _ Shared03.fact140 fact61 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h325 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h325
private theorem fact136 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h324 : Nonempty (ℕ → Bool) := condition0
  have _h326 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact180 fact60 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact137 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h331 : Nonempty (ℕ → Bool) := condition0
  have _h332 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact176 fact77 Shared03.fact180 fact60 fact7 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact139 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact140 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact141 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic218 _ _ _ _ _ Shared03.fact134 fact31 fact70 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact142 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic48 _ _ _ fact25 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact143 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic48 _ _ _ fact46 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact144 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact45 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact145 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact44 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact146 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact147 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact128 fact12 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact148 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic57 _ _ _ Shared03.fact176 fact77 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nonempty Bool := by
  have h356 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h356
  have h355 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h356
    exact (inferInstance))
  exact h355
private theorem fact150 : ¬(PreconnectedSpace (sp4)) :=
  have _h357 : Nonempty Bool := condition149
  have _h358 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic92 _ _ _ Shared03.fact45 («conditional_rule.product-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact151 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h361 : Nonempty Bool := condition149
  have _h362 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic92 _ _ _ Shared03.fact46 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact152 : LocallyConnectedSpace (sp4) :=
  propLogic9 _ _ _ Shared03.fact61 fact13 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact153 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic115 _ _ _ Shared03.fact44 fact9 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact154 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact155 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h371 : Nonempty Bool := condition149
  have _h372 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact15 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact156 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have _h375 : Nonempty Bool := condition149
  have _h376 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact18 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact157 : ¬(TotallySeparatedSpace (sp4)) :=
  have _h379 : Nonempty Bool := condition149
  have _h380 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact20 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact158 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h383 : Nonempty Bool := condition149
  have _h384 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact26 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact159 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h387 : Nonempty Bool := condition149
  have _h388 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic94 _ _ _ fact28 («conditional_rule.product-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact160 : ¬(DiscreteTopology (sp4)) :=
  have _h391 : Nonempty Bool := condition149
  propLogic40 _ _ fact8 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact161 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have _h394 : Nonempty Bool := condition149
  have _h395 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact32 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact162 : SigmaCompactSpace (sp4) :=
  propLogic9 _ _ _ Shared03.fact70 fact34 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact163 : RegularSpace (sp4) :=
  propLogic9 _ _ _ Shared03.fact66 fact38 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact164 : T1Space (sp4) :=
  propLogic9 _ _ _ Shared03.fact73 fact24 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact165 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have _h405 : Nonempty Bool := condition149
  have _h406 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact46 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact166 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic81 _ _ _ _ _ fact162 fact163 fact164 fact165 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact167 : ¬(ContractibleSpace (sp4)) :=
  propLogic92 _ _ _ Shared03.fact47 («conditional_rule.product-contractible» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact168 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic116 _ _ _ Shared03.fact54 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact169 : CompactSpace (sp4) :=
  propLogic9 _ _ _ Shared03.fact39 fact31 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact170 : LocallyCompactSpace (sp4) :=
  propLogic9 _ _ _ Shared03.fact60 fact53 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact171 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic93 _ _ _ Shared03.fact63 fact57 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact172 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic94 _ _ _ fact61 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact173 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h422 : Nonempty Bool := condition149
  have _h423 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic213 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 fact60 fact63 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact174 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact175 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h428 : Nonempty Bool := condition149
  have _h429 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 Shared03.fact69 fact60 fact22 fact63 («conditional_rule.product-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact177 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h434 : Nonempty Bool := condition149
  have _h435 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic116 _ _ _ Shared03.fact67 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact178 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h438 : Nonempty Bool := condition149
  have _h439 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic215 _ _ _ _ _ fact31 fact70 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact179 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have _h442 : Nonempty Bool := condition149
  have _h443 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact25 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact180 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  have _h446 : Nonempty Bool := condition149
  have _h447 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact45 («conditional_rule.product-finite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact181 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  have _h450 : Nonempty Bool := condition149
  have _h451 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact44 («conditional_rule.product-countable-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact182 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  have _h454 : Nonempty Bool := condition149
  have _h455 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic118 _ _ _ fact43 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact183 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic9 _ _ _ Shared03.fact41 fact12 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact184 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic9 _ _ _ Shared03.fact69 fact77 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact185 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail :=
  propLogic4 _ _ fact56 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact186 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic193 _ _ _ _ fact12 fact77 fact17 (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact187 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact188 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact189 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail) :=
  propLogic6 _ _ fact188 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty (ℕ → ℕ) := by
  have h472 : Nonempty (ℕ → ℕ) := inferInstance
  exact h472
private theorem fact191 : ¬(PreconnectedSpace (sp3)) :=
  have _h473 : Nonempty (ℕ → ℕ) := condition190
  have _h474 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact192 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h477 : Nonempty (ℕ → ℕ) := condition190
  have _h478 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared00.fact15 («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact193 : ¬(LocallyConnectedSpace (sp3)) :=
  have _h481 : Nonempty (ℕ → ℕ) := condition190
  have _h482 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared00.fact48 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact194 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic139 _ _ _ Shared00.fact54 fact9 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact195 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact194 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3)))
private theorem fact196 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  have _h489 : Nonempty (ℕ → ℕ) := condition190
  have _h490 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact15 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact197 : ¬(TotallyDisconnectedSpace (sp3)) :=
  have _h493 : Nonempty (ℕ → ℕ) := condition190
  have _h494 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact18 («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact198 : ¬(TotallySeparatedSpace (sp3)) :=
  have _h497 : Nonempty (ℕ → ℕ) := condition190
  have _h498 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact20 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h501 : Nonempty (ℕ → ℕ) := condition190
  have _h502 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic48 _ _ _ fact26 («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact200 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h505 : Nonempty (ℕ → ℕ) := condition190
  have _h506 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared00.fact52 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact201 : ¬(DiscreteTopology (sp3)) :=
  have _h509 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic40 _ _ Shared00.fact31 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact202 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  have _h512 : Nonempty (ℕ → ℕ) := condition190
  have _h513 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact32 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact203 : BaireSpace (ℕ → ℕ) :=
  propLogic2 _ _ Shared00.fact6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact204 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  have _h518 : Nonempty (ℕ → ℕ) := condition190
  have _h519 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic43 _ _ _ _ _ _ _ _ _ _ _ _ _ fact203 Shared00.fact34 Shared00.fact45 fact18 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact205 : ¬(ContractibleSpace (sp3)) :=
  propLogic44 _ _ _ Shared00.fact16 («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact206 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic55 _ _ _ Shared00.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact207 : ¬(CompactSpace (sp3)) :=
  have _h526 : Nonempty (ℕ → ℕ) := condition190
  have _h527 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared00.fact3 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact208 : ¬(LocallyCompactSpace (sp3)) :=
  have _h530 : Nonempty (ℕ → ℕ) := condition190
  have _h531 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic55 _ _ _ Shared00.fact47 («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact209 : ¬(SigmaCompactSpace (sp3)) :=
  have _h534 : Nonempty (ℕ → ℕ) := condition190
  have _h535 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic44 _ _ _ Shared00.fact53 («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact210 : TopologyByExample.NowhereLocallyCompactSpace (sp3) :=
  propLogic168 _ _ _ Shared00.fact22 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact211 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic44 _ _ _ Shared00.fact45 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h542 : Nonempty (ℕ → ℕ) := condition190
  have _h543 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic163 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact43 fact60 fact63 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact214 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h548 : Nonempty (ℕ → ℕ) := condition190
  have _h549 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic37 _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact43 Shared00.fact19 fact60 fact22 fact63 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact216 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h554 : Nonempty (ℕ → ℕ) := condition190
  have _h555 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic55 _ _ _ Shared00.fact51 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact217 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h558 : Nonempty (ℕ → ℕ) := condition190
  have _h559 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic46 _ _ _ _ _ fact31 fact70 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact218 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  have _h562 : Nonempty (ℕ → ℕ) := condition190
  have _h563 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact25 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact219 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  have _h566 : Nonempty (ℕ → ℕ) := condition190
  have _h567 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact46 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact220 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  have _h570 : Nonempty (ℕ → ℕ) := condition190
  have _h571 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact45 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact221 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  have _h574 : Nonempty (ℕ → ℕ) := condition190
  have _h575 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact44 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact222 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3)) :=
  have _h578 : Nonempty (ℕ → ℕ) := condition190
  have _h579 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic41 _ _ _ fact43 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact223 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic34 _ _ _ Shared00.fact6 fact12 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact224 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic34 _ _ _ Shared00.fact19 fact77 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact225 : ¬(PreconnectedSpace (sp1)) :=
  have _h586 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h587 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact226 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h590 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h591 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact227 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact349 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact228 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact225 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact229 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic94 _ _ _ fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact230 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact229 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact231 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic94 _ _ _ fact15 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact232 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic94 _ _ _ fact18 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact233 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic94 _ _ _ fact20 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic94 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic94 _ _ _ fact28 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact236 : ¬(DiscreteTopology (sp1)) :=
  propLogic94 _ _ _ fact8 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact237 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic94 _ _ _ fact32 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact238 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact239 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact225 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact240 : ¬(CompactSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact332 («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact241 : LocallyCompactSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact348 fact53 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact242 : SigmaCompactSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact354 fact34 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact243 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic94 _ _ _ fact57 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact244 : TopologyByExample.HasIsolatedPoint (sp1) :=
  propLogic159 _ _ _ Shared00.fact345 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact245 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h630 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h631 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact356 fact60 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact246 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact247 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h636 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := condition1
  have _h637 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact352 fact77 Shared00.fact356 fact60 fact7 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact248 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact246 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact249 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic118 _ _ _ fact68 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact250 : SecondCountableTopology (sp1) :=
  propLogic91 _ _ _ Shared00.fact351 fact22 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact251 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic94 _ _ _ fact25 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h648 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h643 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact250 fact251 h648
  exact h643
private theorem fact253 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic94 _ _ _ fact46 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact254 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic94 _ _ _ fact45 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact255 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  propLogic94 _ _ _ fact44 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact256 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  propLogic94 _ _ _ fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact257 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact333 fact12 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact258 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic91 _ _ _ Shared00.fact352 fact77 («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact259 : ¬(PreconnectedSpace (sp7)) :=
  have _h662 : Nonempty ℕ := condition79
  have _h663 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact260 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h666 : Nonempty ℕ := condition79
  have _h667 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact261 : LocallyConnectedSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact157 fact13 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact262 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact263 : ¬(TopologyByExample.HasCountableDispersionSet (sp7)) :=
  propLogic48 _ _ _ fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact264 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact263 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp7)))
private theorem fact265 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact15 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact266 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic48 _ _ _ fact18 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact267 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic48 _ _ _ fact20 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact269 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic48 _ _ _ fact28 («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact270 : ¬(DiscreteTopology (sp7)) :=
  propLogic48 _ _ _ fact8 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact271 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic48 _ _ _ fact32 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact272 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact260 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact273 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact259 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact274 : ¬(CompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact275 : LocallyCompactSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact158 fact53 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact276 : SigmaCompactSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact178 fact34 («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact277 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic44 _ _ _ Shared03.fact169 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact278 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic168 _ _ _ Shared03.fact168 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact279 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h706 : Nonempty ℕ := condition79
  have _h707 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 fact60 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact280 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact281 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h712 : Nonempty ℕ := condition79
  have _h713 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic217 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact116 fact77 Shared03.fact183 fact60 fact7 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact282 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact280 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact283 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic55 _ _ _ Shared02.fact103 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact284 : SecondCountableTopology (sp7) :=
  propLogic57 _ _ _ Shared03.fact120 fact22 («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact285 : ¬(TopologyByExample.EmbeddableInRealLine (sp7)) :=
  propLogic48 _ _ _ fact25 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h724 : (SecondCountableTopology (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : SecondCountableTopology (sp7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7))
  have h719 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) fact284 fact285 h724
  exact h719
private theorem fact287 : ¬(TopologyByExample.DimAtMostOneSpace (sp7)) :=
  propLogic48 _ _ _ fact46 («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact288 : ¬(TopologyByExample.FiniteDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact45 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact289 : ¬(TopologyByExample.CountableDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact44 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact290 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7)) :=
  propLogic48 _ _ _ fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact291 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact129 fact12 («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact292 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic57 _ _ _ Shared03.fact116 fact77 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact293 : ¬(PreconnectedSpace (sp5)) :=
  have _h738 : Nonempty Bool := condition149
  have _h739 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact294 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h742 : Nonempty Bool := condition149
  have _h743 : Nonempty TopologyByExample.HilbertCubeWithTail := condition2
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact295 : LocallyConnectedSpace (sp5) :=
  propLogic91 _ _ _ Shared03.fact61 fact13 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact296 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact297 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic94 _ _ _ fact17 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact298 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact297 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic94 _ _ _ fact15 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact300 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic94 _ _ _ fact18 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact301 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic94 _ _ _ fact20 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact302 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic94 _ _ _ fact26 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact303 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic94 _ _ _ fact28 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact304 : ¬(DiscreteTopology (sp5)) :=
  propLogic94 _ _ _ fact8 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact305 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic94 _ _ _ fact32 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact306 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact307 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact293 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact308 : CompactSpace (sp5) :=
  propLogic91 _ _ _ Shared03.fact39 fact31 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact309 : LocallyCompactSpace (sp5) :=
  propLogic91 _ _ _ Shared03.fact60 fact53 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact310 : SigmaCompactSpace (sp5) :=
  propLogic91 _ _ _ Shared03.fact70 fact34 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact311 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact312 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic159 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact313 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h782 : Nonempty Bool := condition149
  have _h783 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic202 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact64 fact60 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact314 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact313 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact315 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h788 : Nonempty Bool := condition149
  have _h789 : Nontrivial TopologyByExample.HilbertCubeWithTail := condition135
  propLogic219 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact69 fact77 Shared03.fact64 fact60 fact7 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact314 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact317 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic116 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact318 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic128 _ _ _ _ _ Shared03.fact39 fact31 fact70 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact319 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic94 _ _ _ fact25 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact320 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic94 _ _ _ fact46 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact321 : ¬(TopologyByExample.FiniteDimensionalSpace (sp5)) :=
  propLogic94 _ _ _ fact45 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact322 : ¬(TopologyByExample.CountableDimensionalSpace (sp5)) :=
  propLogic94 _ _ _ fact44 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact323 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5)) :=
  propLogic94 _ _ _ fact43 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic91 _ _ _ Shared03.fact41 fact12 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact325 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic91 _ _ _ Shared03.fact69 fact77 («conditional_rule.sum-separable» (X := (Bool)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition326 : Nonempty (ℕ → unitInterval) := by
  have h812 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition327 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := by
  have h815 : Nonempty (ℕ → Bool) := condition0
  let : Nonempty (ℕ → Bool) := h815
  have h814 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := inferInstance
  exact h814
private theorem fact328 : ¬(PreconnectedSpace (sp8)) :=
  have _h813 : Nonempty (ℕ → unitInterval) := condition326
  have _h816 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition327
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact329 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h819 : Nonempty (ℕ → unitInterval) := condition326
  have _h820 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition327
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact330 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic154 _ _ _ Shared03.fact361 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact331 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact328 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact332 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic153 _ _ _ Shared01.fact107 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact333 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact334 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact278 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact335 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact304 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact336 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact308 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact314 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact338 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact283 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact339 : ¬(DiscreteTopology (sp8)) :=
  propLogic153 _ _ _ Shared02.fact243 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact340 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact279 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact341 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact342 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact328 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact343 : CompactSpace (sp8) :=
  propLogic152 _ _ _ Shared01.fact85 Shared03.fact356 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact344 : LocallyCompactSpace (sp8) :=
  propLogic152 _ _ _ Shared01.fact112 Shared03.fact360 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact345 : SigmaCompactSpace (sp8) :=
  propLogic152 _ _ _ Shared02.fact264 Shared03.fact363 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact346 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact266 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact347 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic155 _ _ _ Shared03.fact359 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact348 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h859 : Nonempty (ℕ → unitInterval) := condition326
  have _h860 : Nonempty ((ℕ → Bool) ⊕ (Bool)) := condition327
  propLogic207 _ _ _ Shared02.fact256 Shared03.fact361 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact349 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact348 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact350 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic14 _ _ _ Shared01.fact93 Shared03.fact358 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact351 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact349 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact352 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic175 _ _ _ Shared02.fact281 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact353 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic220 _ _ _ _ _ Shared01.fact85 Shared03.fact356 Shared01.fact110 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact354 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic153 _ _ _ Shared01.fact106 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact355 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact239 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact356 : ¬(TopologyByExample.FiniteDimensionalSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact238 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact357 : ¬(TopologyByExample.CountableDimensionalSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact234 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact358 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8)) :=
  propLogic153 _ _ _ Shared02.fact233 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact359 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic152 _ _ _ Shared02.fact212 Shared03.fact357 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact360 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic152 _ _ _ Shared02.fact291 Shared03.fact362 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := ((ℕ → Bool) ⊕ (Bool))))
private theorem fact361 : ¬(PreconnectedSpace (sp9)) :=
  have _h887 : Nonempty Bool := condition149
  have _h888 : Nonempty (ℕ → unitInterval) := condition326
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact362 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h891 : Nonempty Bool := condition149
  have _h892 : Nonempty (ℕ → unitInterval) := condition326
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact363 : LocallyConnectedSpace (sp9) :=
  propLogic91 _ _ _ Shared03.fact61 Shared02.fact256 («conditional_rule.sum-locally-connected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact364 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact365 : ¬(TopologyByExample.HasCountableDispersionSet (sp9)) :=
  propLogic94 _ _ _ Shared01.fact107 («conditional_rule.sum-has-countable-dispersion-set» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact366 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact365 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp9)))
private theorem fact367 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact278 («conditional_rule.sum-totally-path-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact368 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact304 («conditional_rule.sum-totally-disconnected» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact369 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact308 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact314 («conditional_rule.sum-zero-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact371 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact283 («conditional_rule.sum-scattered» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact372 : ¬(DiscreteTopology (sp9)) :=
  propLogic94 _ _ _ Shared02.fact243 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact373 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact279 («conditional_rule.sum-punctiform» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact374 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact375 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact361 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact376 : CompactSpace (sp9) :=
  propLogic91 _ _ _ Shared03.fact39 Shared01.fact85 («conditional_rule.sum-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact377 : LocallyCompactSpace (sp9) :=
  propLogic91 _ _ _ Shared03.fact60 Shared01.fact112 («conditional_rule.sum-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact378 : SigmaCompactSpace (sp9) :=
  propLogic91 _ _ _ Shared03.fact70 Shared02.fact264 («conditional_rule.sum-sigma-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact379 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic92 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact380 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic159 _ _ _ Shared03.fact57 («conditional_rule.sum-has-isolated-point-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact381 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h931 : Nonempty Bool := condition149
  have _h932 : Nonempty (ℕ → unitInterval) := condition326
  propLogic183 _ _ _ _ _ Shared03.fact64 Shared02.fact304 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact382 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact383 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic9 _ _ _ Shared03.fact49 Shared01.fact93 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact384 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact385 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic116 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact386 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic128 _ _ _ _ _ Shared03.fact39 Shared01.fact85 Shared01.fact110 («conditional_rule.sum-linearly-orderable-compact» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact387 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic94 _ _ _ Shared01.fact106 («conditional_rule.sum-embeddable-in-real-line» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact388 : ¬(TopologyByExample.DimAtMostOneSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact239 («conditional_rule.sum-dim-at-most-one» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact389 : ¬(TopologyByExample.FiniteDimensionalSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact238 («conditional_rule.sum-finite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact390 : ¬(TopologyByExample.CountableDimensionalSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact234 («conditional_rule.sum-countable-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact391 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9)) :=
  propLogic94 _ _ _ Shared02.fact233 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact392 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic91 _ _ _ Shared03.fact41 Shared02.fact212 («conditional_rule.sum-completely-metrizable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact393 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic91 _ _ _ Shared03.fact69 Shared02.fact291 («conditional_rule.sum-separable» (X := (Bool)) (Y := (ℕ → unitInterval)))
private theorem fact394 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_preconnectedSpace
private theorem fact395 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact394 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact396 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact397 : LocallyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact398 : LocallyConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact399 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact394 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact400 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
private theorem fact401 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact400 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact402 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
private theorem fact403 : ¬(DiscreteTopology TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact402 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact404 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic12 _ _ _ fact397 fact403 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact405 : ¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact400 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact406 : ¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact405 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact407 : SecondCountableTopology TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact408 : LindelofSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact409 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
private theorem fact410 : ¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion) :=
  propLogic25 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact411 : ¬(Countable TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact400 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact412 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion) :=
  propLogic24 _ _ _ fact407 fact411 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact413 : LocallyCompactSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
private theorem fact414 : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact415 : T2Space TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact414 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact416 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion) :=
  propLogic165 _ _ _ _ fact413 fact415 fact405 (fun _ _ _ ↦ «conditional_rule.locally-compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact417 : ¬(ContractibleSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact395 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact418 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion) :=
  propLogic5 _ _ fact394 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact419 : ¬(CompactSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_compactSpace
private theorem fact420 : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem fact421 : SigmaCompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic21 _ _ _ fact408 fact420 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact422 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HyperbolicRegion :=
  propLogic9 _ _ _ fact414 fact420 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact423 : BaireSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact424 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition425 : Nonempty TopologyByExample.HyperbolicRegion := by
  have h1000 : Nonempty TopologyByExample.HyperbolicRegion := inferInstance
  exact h1000
private theorem fact426 : ¬(Subsingleton TopologyByExample.HyperbolicRegion) :=
  have _h1001 : Nonempty TopologyByExample.HyperbolicRegion := condition425
  propLogic5 _ _ fact424 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact427 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion) :=
  propLogic72 _ _ _ _ _ fact415 fact423 fact421 fact426 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact428 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
private theorem fact429 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact428 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact430 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion) :=
  propLogic6 _ _ fact429 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact431 : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
private theorem fact432 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := by
  have h1009 : (SecondCountableTopology TopologyByExample.HyperbolicRegion) → (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := by
    clear * -
    let X : Type _ := TopologyByExample.HyperbolicRegion
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HyperbolicRegion := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
  have h1008 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) (SecondCountableTopology TopologyByExample.HyperbolicRegion) fact407 fact432 h1009
  exact h1008
private theorem fact434 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
private theorem fact435 : RegularSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact414 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact436 : TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic22 _ _ _ _ fact434 fact407 fact435 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact437 : PerfectlyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact414 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact438 : CompletelyNormalSpace TopologyByExample.HyperbolicRegion :=
  propLogic2 _ _ fact437 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact439 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogic19 _ _ _ _ fact407 fact438 fact436 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact440 : TopologicalSpace.SeparableSpace TopologyByExample.HyperbolicRegion :=
  propLogic4 _ _ fact407 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HyperbolicRegion)))
-- 0000000000000000110000000000000: product(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact3, fact4, fact5, fact10, fact11, fact16, fact19, fact21, fact27, fact29, fact30, fact33, fact48, fact49, fact50, fact51, fact54, fact35, fact58, fact62, fact64, fact65, fact66, fact67, fact69, fact71, fact72, fact47, fact73, fact74, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196608 : Nat).testBit i.val) :=
  Core.mk_realises 196608 (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact10) (dec_false fact11) (dec_false fact16) (dec_false fact19) (dec_false fact21) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact33) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact54) (dec_true fact35) (dec_false fact58) (dec_false fact62) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false fact47) (dec_false fact73) (dec_false fact74) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196608 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact76, fact78⟩, realises16⟩
-- 0010000000000000110000000000000: product(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact96, fact97, fact98, fact99, fact100, fact92, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact95, fact110, fact111, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (196612 : Nat).testBit i.val) :=
  Core.mk_realises 196612 (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_true fact92) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact95) (dec_false fact110) (dec_false fact111) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196612 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact113, fact114⟩, realises17⟩
-- 0000000000000001110000000000000: sum(cantor-set, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact115, fact116, fact117, fact118, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact119, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229376 : Nat).testBit i.val) :=
  Core.mk_realises 229376 (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact119) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229376 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact147, fact148⟩, realises18⟩
-- 0010000000000001110000000000000: product(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(PreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact166, fact167, fact168, fact169, fact170, fact162, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact165, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((Bool) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (229380 : Nat).testBit i.val) :=
  Core.mk_realises 229380 (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_true fact162) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact165) (dec_false fact180) (dec_false fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229380 : Nat).testBit i.val) :=
  ⟨((Bool) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact183, fact184⟩, realises19⟩
-- 1110000000000111110000000000000: hilbert-cube-with-tail
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (PreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(DiscreteTopology TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail)) ∧ (ContractibleSpace TopologyByExample.HilbertCubeWithTail) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail) ∧ (CompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (LocallyCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (SigmaCompactSpace TopologyByExample.HilbertCubeWithTail) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HilbertCubeWithTail, @OrderTopology TopologyByExample.HilbertCubeWithTail _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.HilbertCubeWithTail)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail)) := ⟨fact60, fact185, fact13, fact186, fact187, fact15, fact18, fact20, fact26, fact28, fact8, fact32, fact17, fact56, fact59, fact31, fact53, fact34, fact57, fact61, fact63, fact188, fact7, fact189, fact68, fact70, fact25, fact46, fact45, fact44, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.HilbertCubeWithTail) = (fun i ↦ (253959 : Nat).testBit i.val) :=
  Core.mk_realises 253959 (dec_true fact60) (dec_true fact185) (dec_true fact13) (dec_false fact186) (dec_false fact187) (dec_false fact15) (dec_false fact18) (dec_false fact20) (dec_false fact26) (dec_false fact28) (dec_false fact8) (dec_false fact32) (dec_false fact17) (dec_true fact56) (dec_true fact59) (dec_true fact31) (dec_true fact53) (dec_true fact34) (dec_false fact57) (dec_false fact61) (dec_false fact63) (dec_false fact188) (dec_false fact7) (dec_false fact189) (dec_false fact68) (dec_false fact70) (dec_false fact25) (dec_false fact46) (dec_false fact45) (dec_false fact44) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (253959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HilbertCubeWithTail), inferInstance, ⟨fact12, fact77⟩, realises20⟩
-- 0000000000000000001000000000000: product(baire-space, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (262144 : Nat).testBit i.val) :=
  Core.mk_realises 262144 (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (262144 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact223, fact224⟩, realises21⟩
-- 0000000000000000110100000000000: sum(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact225, fact226, fact227, fact228, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact229, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact252, fact251, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720896 : Nat).testBit i.val) :=
  Core.mk_realises 720896 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact229) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact252) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720896 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact257, fact258⟩, realises31⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact259, fact260, fact261, fact262, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact263, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact286, fact285, fact287, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact263) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact275) (dec_true fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact286) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact291, fact292⟩, realises32⟩
-- 0010000000000001110100000000000: sum(finite-discrete, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (LocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨fact293, fact294, fact295, fact296, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact297, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (753668 : Nat).testBit i.val) :=
  Core.mk_realises 753668 (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact297) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753668 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨fact324, fact325⟩, realises34⟩
-- 0000000000000001110100100000000: sum(hilbert-cube, sum(cantor-set, finite-discrete))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (CompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), @OrderTopology ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))))) := ⟨fact328, fact329, fact330, fact331, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact332, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))) = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  Core.mk_realises 4947968 (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact332) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact344) (dec_true fact345) (dec_false fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947968 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ ((ℕ → Bool) ⊕ (Bool))), inferInstance, ⟨fact359, fact360⟩, realises44⟩
-- 0010000000000001110100100000000: sum(finite-discrete, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(PreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (CompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (LocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((Bool) ⊕ (ℕ → unitInterval)), @OrderTopology ((Bool) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) ⊕ (ℕ → unitInterval)))) := ⟨fact361, fact362, fact363, fact364, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact365, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((Bool) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  Core.mk_realises 4947972 (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact365) (dec_false fact374) (dec_false fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4947972 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (ℕ → unitInterval)), inferInstance, ⟨fact392, fact393⟩, realises45⟩
-- 0010000000000000110000000000111: hyperbolic-region
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyConnectedSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(DiscreteTopology TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion)) ∧ (¬(ContractibleSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion)) ∧ (¬(CompactSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyCompactSpace TopologyByExample.HyperbolicRegion) ∧ (SigmaCompactSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion) := ⟨fact394, fact395, fact398, fact399, fact401, fact404, fact405, fact406, fact410, fact412, fact403, fact416, fact400, fact417, fact418, fact419, fact413, fact421, fact427, fact424, fact428, fact429, fact402, fact430, fact431, fact433, fact432, fact409, fact434, fact436, fact439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.HyperbolicRegion) = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  Core.mk_realises 1879244804 (dec_false fact394) (dec_false fact395) (dec_true fact398) (dec_false fact399) (dec_false fact401) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact410) (dec_false fact412) (dec_false fact403) (dec_false fact416) (dec_false fact400) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact413) (dec_true fact421) (dec_false fact427) (dec_false fact424) (dec_false fact428) (dec_false fact429) (dec_false fact402) (dec_false fact430) (dec_false fact431) (dec_false fact433) (dec_false fact432) (dec_false fact409) (dec_true fact434) (dec_true fact436) (dec_true fact439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HyperbolicRegion), inferInstance, ⟨fact422, fact440⟩, realises75⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
