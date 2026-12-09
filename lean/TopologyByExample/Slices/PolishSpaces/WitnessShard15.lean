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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesExamples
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
import TopologyByExample.Theorems.SineCurveArcs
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp1 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)
private noncomputable abbrev sp2 := ((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev sp3 := (Circle × Circle) ⊕ (ℕ → Bool)
private noncomputable abbrev sp4 := (Bool) × (Circle × Circle)
private noncomputable abbrev sp5 := (Circle × Circle) ⊕ (Bool)
private noncomputable abbrev sp6 := (ℕ → ℝ) ⊕ (unitInterval)
private theorem fact0 : ¬(PreconnectedSpace (sp3)) :=
  have h3 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h3
  have h4 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h4
  have _h2 : Nonempty (Circle × Circle) := inferInstance
  have _h5 : Nonempty (ℕ → Bool) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h9 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h9
  have h10 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h10
  have _h8 : Nonempty (Circle × Circle) := inferInstance
  have _h11 : Nonempty (ℕ → Bool) := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact2 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact97 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic97 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact6 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h23 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h24 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic75 _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact9 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h29 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h30 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic75 _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic97 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact11 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h35 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h36 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic75 _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic97 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact13 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h41 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h42 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic75 _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact14 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic97 _ _ _ fact13 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact15 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact109 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact16 : ¬(DiscreteTopology (sp3)) :=
  propLogic99 _ _ _ Shared02.fact83 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact17 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h51 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h52 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic78 _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact18 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic97 _ _ _ fact17 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact19 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact20 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact21 : CompactSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact329 Shared02.fact329 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact22 : CompactSpace (sp3) :=
  propLogic96 _ _ _ fact21 Shared02.fact62 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact23 : RegularSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact336 Shared02.fact336 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact24 : RegularSpace (sp3) :=
  propLogic96 _ _ _ fact23 Shared02.fact94 («conditional_rule.sum-regular» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact25 : WeaklyLocallyCompactSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact330 Shared02.fact330 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact26 : WeaklyLocallyCompactSpace (sp3) :=
  propLogic96 _ _ _ fact25 Shared02.fact95 («conditional_rule.sum-weakly-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact27 : LocallyCompactSpace (sp3) :=
  propLogic1 _ _ _ fact24 fact26 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp3)))
private theorem fact28 : SigmaCompactSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact335 Shared02.fact335 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact29 : SigmaCompactSpace (sp3) :=
  propLogic96 _ _ _ fact28 Shared02.fact100 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact30 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ Shared02.fact101 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact31 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic75 _ _ Shared02.fact357 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic98 _ _ _ fact31 Shared02.fact84 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact33 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic76 _ _ Shared00.fact35 Shared00.fact35 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h87 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h87
  have h88 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h88
  have _h86 : Nonempty (Circle × Circle) := inferInstance
  have _h89 : Nonempty (ℕ → Bool) := inferInstance
  propLogic241 _ _ _ fact33 Shared02.fact97 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact35 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact34 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact36 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact37 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact36 Shared02.fact85 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact38 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact35 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact39 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic112 _ _ _ Shared02.fact108 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact40 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h101 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h102 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic242 _ _ _ Shared02.fact329 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact41 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic134 _ _ _ _ _ fact21 Shared02.fact62 fact40 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact42 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact43 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic97 _ _ _ fact42 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact44 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact45 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic97 _ _ _ fact44 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact46 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact47 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ fact46 Shared02.fact89 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact48 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact345 Shared02.fact345 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact49 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic96 _ _ _ fact48 Shared02.fact87 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact50 : SecondCountableTopology (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact344 Shared02.fact344 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact51 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic243 _ _ _ _ _ Shared02.fact329 Shared02.fact337 Shared02.fact366 Shared02.fact329 Shared02.fact337 Shared02.fact366 Shared02.fact344 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact52 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact53 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic12 _ _ _ _ fact50 fact52 fact48 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact54 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic96 _ _ _ fact53 Shared02.fact120 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact55 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact331 Shared02.fact331 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact56 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic96 _ _ _ fact55 Shared02.fact57 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact57 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact362 Shared02.fact362 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact58 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic96 _ _ _ fact57 Shared02.fact111 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact59 : ¬(PreconnectedSpace (sp2)) :=
  have h136 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h136
  have h137 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h137
  have h135 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h135
  have _h134 : Nonempty (sp3) := inferInstance
  have h139 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h139
  have _h138 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h139
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact60 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h144 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h144
  have h145 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h145
  have h143 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h143
  have _h142 : Nonempty (sp3) := inferInstance
  have h147 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h147
  have _h146 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h147
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact61 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact2 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact62 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact59 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact63 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic97 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact64 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact63 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact65 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact66 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic97 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact67 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic97 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact69 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic97 _ _ _ fact15 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact70 : ¬(DiscreteTopology (sp2)) :=
  propLogic97 _ _ _ fact16 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact71 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic97 _ _ _ fact18 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact72 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact60 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact73 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact74 : CompactSpace (sp2) :=
  propLogic96 _ _ _ fact22 Shared02.fact61 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact75 : RegularSpace (sp2) :=
  propLogic96 _ _ _ fact24 Shared02.fact93 («conditional_rule.sum-regular» (X := (sp3)) (Y := (Bool)))
private theorem fact76 : WeaklyLocallyCompactSpace (sp2) :=
  propLogic96 _ _ _ fact26 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact77 : LocallyCompactSpace (sp2) :=
  propLogic1 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp2)))
private theorem fact78 : SigmaCompactSpace (sp2) :=
  propLogic96 _ _ _ fact29 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact79 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic99 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact80 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic108 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact81 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h192 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h192
  have h193 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h193
  have h191 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h191
  have _h190 : Nonempty (sp3) := inferInstance
  have h195 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h195
  have _h194 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h195
    exact (inferInstance))
  propLogic113 _ _ _ fact2 Shared02.fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact82 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact81 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact83 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact37 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact84 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact82 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic112 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact86 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic134 _ _ _ _ _ fact22 Shared02.fact61 fact41 («conditional_rule.sum-linearly-orderable-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact87 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic97 _ _ _ fact43 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
private theorem fact88 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic97 _ _ _ fact45 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact89 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic96 _ _ _ fact47 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact90 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic96 _ _ _ fact49 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact91 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic96 _ _ _ fact54 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact92 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic96 _ _ _ fact56 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact93 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic96 _ _ _ fact58 Shared02.fact110 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
private theorem fact94 : ¬(PreconnectedSpace (sp6)) :=
  have _h222 : Nonempty (ℕ → ℝ) := inferInstance
  have _h223 : Nonempty unitInterval := inferInstance
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact95 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h226 : Nonempty (ℕ → ℝ) := inferInstance
  have _h227 : Nonempty unitInterval := inferInstance
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact96 : LocallyConnectedSpace (sp6) :=
  propLogic55 _ _ _ Shared03.fact297 Shared03.fact174 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact97 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic14 _ _ fact94 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact98 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic36 _ _ _ Shared03.fact291 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact99 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact100 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact298 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact101 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact305 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact102 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact306 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact307 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact104 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact302 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact105 : ¬(DiscreteTopology (sp6)) :=
  propLogic36 _ _ _ Shared03.fact289 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact106 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact299 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact107 : ¬(ContractibleSpace (sp6)) :=
  propLogic14 _ _ fact95 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact108 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact94 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact109 : ¬(CompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact277 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact110 : ¬(WeaklyLocallyCompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact295 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact111 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic14 _ _ fact110 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp6)))
private theorem fact112 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact304 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact113 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic41 _ _ _ Shared01.fact347 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact114 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic49 _ _ _ Shared03.fact293 Shared01.fact342 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact115 : LocallyCompactSpace unitInterval :=
  propLogic1 _ _ _ Shared03.fact156 Shared03.fact131 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact116 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h270 : Nonempty (ℕ → ℝ) := inferInstance
  have _h271 : Nonempty unitInterval := inferInstance
  propLogic244 _ _ _ _ _ Shared03.fact296 fact115 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact117 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact116 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact118 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic151 _ _ _ _ _ _ _ _ _ _ Shared03.fact303 Shared03.fact208 Shared03.fact292 fact115 Shared03.fact192 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact117 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact120 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic51 _ _ _ Shared03.fact301 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact121 : SecondCountableTopology (sp6) :=
  propLogic55 _ _ _ Shared03.fact283 Shared03.fact148 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact122 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic36 _ _ _ Shared03.fact290 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h286 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h281 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact121 fact122 h286
  exact h281
private theorem fact124 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact288 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact125 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact287 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact126 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact285 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact127 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic36 _ _ _ Shared03.fact284 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact128 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic55 _ _ _ Shared03.fact278 Shared03.fact132 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact129 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic55 _ _ _ Shared03.fact303 Shared03.fact208 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact130 : ¬(PreconnectedSpace (sp4)) :=
  have h301 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h301
  have _h300 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h301
    exact (inferInstance))
  have h303 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h303
  have h304 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h304
  have _h302 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared02.fact66 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact131 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h308 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h308
  have _h307 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h308
    exact (inferInstance))
  have h310 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h310
  have h311 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h311
  have _h309 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared02.fact68 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact132 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact134 fact33 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact133 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact134 : ¬(Subsingleton (Circle × Circle)) :=
  have h318 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h318
  have h319 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h319
  have _h317 : Nonempty (Circle × Circle) := inferInstance
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact135 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic125 _ _ _ Shared02.fact65 fact134 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact136 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h326 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h326
  have _h325 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h326
    exact (inferInstance))
  have h328 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h328
  have h329 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h329
  have _h327 : Nonempty (Circle × Circle) := inferInstance
  propLogic99 _ _ _ fact7 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact138 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h333 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h333
  have _h332 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h333
    exact (inferInstance))
  have h335 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h335
  have h336 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h336
  have _h334 : Nonempty (Circle × Circle) := inferInstance
  propLogic99 _ _ _ fact9 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact139 : ¬(TotallySeparatedSpace (sp4)) :=
  have h340 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h340
  have _h339 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h340
    exact (inferInstance))
  have h342 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h342
  have h343 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h343
  have _h341 : Nonempty (Circle × Circle) := inferInstance
  propLogic99 _ _ _ fact11 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h347 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h347
  have _h346 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h347
    exact (inferInstance))
  have h349 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h349
  have h350 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h350
  have _h348 : Nonempty (Circle × Circle) := inferInstance
  propLogic99 _ _ _ fact13 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact141 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h354 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h355 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic75 _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact142 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h358 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h358
  have _h357 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h358
    exact (inferInstance))
  have h360 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h360
  have h361 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h361
  have _h359 : Nonempty (Circle × Circle) := inferInstance
  propLogic99 _ _ _ fact141 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact143 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h365 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic65 _ _ Shared02.fact356 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact144 : ¬(DiscreteTopology (sp4)) :=
  have h368 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h368
  have _h367 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h368
    exact (inferInstance))
  propLogic32 _ _ fact143 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact145 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h372 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h372
  have _h371 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h372
    exact (inferInstance))
  have h374 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h374
  have h375 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h375
  have _h373 : Nonempty (Circle × Circle) := inferInstance
  propLogic112 _ _ _ fact17 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact146 : SigmaCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact137 fact28 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact147 : RegularSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact93 fact23 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact148 : T1Space (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact338 Shared02.fact338 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact149 : T1Space (sp4) :=
  propLogic1 _ _ _ Shared02.fact77 fact148 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact150 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h388 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h388
  have _h387 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h388
    exact (inferInstance))
  have h390 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h390
  have h391 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h391
  have _h389 : Nonempty (Circle × Circle) := inferInstance
  propLogic112 _ _ _ fact44 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact151 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic105 _ _ _ _ _ fact146 fact147 fact149 fact150 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact152 : ¬(ContractibleSpace (sp4)) :=
  propLogic97 _ _ _ Shared02.fact125 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact153 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic126 _ _ _ Shared02.fact90 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact154 : CompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact61 fact21 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact155 : LocallyCompactSpace (Circle × Circle) :=
  propLogic76 _ _ Shared00.fact33 Shared00.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact156 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact133 fact155 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact157 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic77 _ _ Shared00.fact36 Shared00.fact36 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact158 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic98 _ _ _ Shared02.fact135 fact157 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact159 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic99 _ _ _ fact31 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact160 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact354 Shared02.fact354 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact161 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact81 fact160 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact162 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact163 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact164 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact80 fact163 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact165 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic224 _ _ _ _ _ Shared02.fact55 fact36 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact166 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic1 _ _ _ Shared02.fact79 fact162 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact167 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h424 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h424
  have _h423 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h424
    exact (inferInstance))
  have h426 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h426
  have h427 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h427
  have _h425 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ Shared02.fact136 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact168 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h431 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h431
  have _h430 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h431
    exact (inferInstance))
  have h433 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h433
  have h434 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h434
  have _h432 : Nonempty (Circle × Circle) := inferInstance
  propLogic211 _ _ _ _ _ fact21 fact40 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact169 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h438 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h438
  have _h437 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h438
    exact (inferInstance))
  have h440 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h440
  have h441 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h441
  have _h439 : Nonempty (Circle × Circle) := inferInstance
  propLogic112 _ _ _ fact42 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact170 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic225 _ _ _ _ _ _ _ _ Shared02.fact55 fact46 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact171 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact127 fact48 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact172 : SecondCountableTopology (sp4) :=
  propLogic1 _ _ _ Shared02.fact73 fact50 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact173 : CompletelyNormalSpace (sp4) :=
  have h452 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h452
  have _h451 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h452
    exact (inferInstance))
  propLogic42 _ _ _ Shared02.fact55 fact52 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact174 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact172 fact173 fact171 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact175 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact56 fact55 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact176 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared02.fact110 fact57 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact177 : ¬(PreconnectedSpace (sp5)) :=
  have h461 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h461
  have h462 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h462
  have _h460 : Nonempty (Circle × Circle) := inferInstance
  have h464 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h464
  have _h463 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h464
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h468 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h468
  have h469 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h469
  have _h467 : Nonempty (Circle × Circle) := inferInstance
  have h471 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h471
  have _h470 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h471
    exact (inferInstance))
  propLogic86 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact179 : LocallyConnectedSpace (sp5) :=
  propLogic55 _ _ _ fact33 Shared02.fact134 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact177 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact181 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic36 _ _ _ fact4 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact182 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact183 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ fact7 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact184 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic36 _ _ _ fact9 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact185 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic36 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ fact13 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact187 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic36 _ _ _ fact141 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact188 : ¬(DiscreteTopology (sp5)) :=
  propLogic36 _ _ _ fact143 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact189 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic36 _ _ _ fact17 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact190 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact178 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact191 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact177 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact192 : CompactSpace (sp5) :=
  propLogic55 _ _ _ fact21 Shared02.fact61 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact193 : RegularSpace (sp5) :=
  propLogic55 _ _ _ fact23 Shared02.fact93 («conditional_rule.sum-regular» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact194 : WeaklyLocallyCompactSpace (sp5) :=
  propLogic55 _ _ _ fact25 Shared02.fact139 («conditional_rule.sum-weakly-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact195 : LocallyCompactSpace (sp5) :=
  propLogic1 _ _ _ fact193 fact194 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp5)))
private theorem fact196 : SigmaCompactSpace (sp5) :=
  propLogic55 _ _ _ fact28 Shared02.fact137 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact135 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact198 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic56 _ _ _ Shared02.fact131 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h515 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h515
  have h516 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h516
  have _h514 : Nonempty (Circle × Circle) := inferInstance
  have h518 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h518
  have _h517 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h518
    exact (inferInstance))
  propLogic135 _ _ _ _ _ fact9 Shared02.fact105 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact200 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact199 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact201 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic26 _ _ _ fact36 Shared02.fact104 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact200 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact203 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic33 _ _ _ Shared02.fact136 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact204 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ fact21 Shared02.fact61 fact40 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact205 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic36 _ _ _ fact42 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact206 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic36 _ _ _ fact44 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact207 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic55 _ _ _ fact46 Shared02.fact129 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact208 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic55 _ _ _ fact48 Shared02.fact127 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact209 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic55 _ _ _ fact53 Shared02.fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact210 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic55 _ _ _ fact55 Shared02.fact56 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact211 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic55 _ _ _ fact57 Shared02.fact110 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact212 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact213 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact214 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact215 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact216 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact217 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact212 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact218 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact219 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact220 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact219 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact221 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact222 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact223 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact224 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact225 : T0Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact226 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic20 _ _ _ fact225 fact221 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact227 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact228 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact227 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact229 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic10 _ _ _ fact214 fact228 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact230 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact219 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact231 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact232 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact233 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact213 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact234 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact235 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact236 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact237 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact238 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact237 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact239 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact236 fact238 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact240 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact237 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact241 : BaireSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact236 fact238 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact242 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact243 : ¬(Subsingleton TopologyByExample.ClosedRealRaySums.Space) :=
  have _h590 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact244 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic22 _ _ _ _ _ fact223 fact241 fact240 fact243 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact245 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact246 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact245 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact247 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact246 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact248 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact249 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact250 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact251 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact252 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact253 : LindelofSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact254 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic24 _ _ _ fact222 fact253 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact255 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ _ fact222 fact254 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h611 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h610 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact249 h611
    exact h610
private theorem fact257 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic12 _ _ _ _ fact255 fact256 fact252 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact258 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact222 fact238 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact259 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact260 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact261 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact262 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact263 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact264 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact265 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact266 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic19 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact267 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact266 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact268 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact265 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact269 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact268 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact270 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact260 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact271 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic17 _ _ _ fact259 fact270 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ _ fact263 fact271 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact273 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact274 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact273 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact275 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact265 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact276 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact277 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact260 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact278 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact279 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact273 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact280 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact273 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact281 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact282 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact283 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic16 _ _ _ _ _ fact264 fact282 fact281 fact278 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact284 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact285 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact286 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic15 _ _ _ _ fact259 fact284 fact285 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact287 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact288 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact287 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact289 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact290 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic24 _ _ _ fact263 fact289 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact291 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ _ fact263 fact290 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact292 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic100 _ _ _ _ _ fact259 fact291 fact282 fact287 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact288 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h666 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h665 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact259 fact261 h666
  exact h665
private theorem fact296 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact297 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact298 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic3 _ _ _ _ _ fact281 fact297 fact284 fact276 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact299 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact300 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic5 _ _ _ _ fact299 fact291 fact297 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact301 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact302 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact303 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic12 _ _ _ _ fact291 fact302 fact300 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact304 : PreconnectedSpace (Circle × Circle) :=
  propLogic76 _ _ Shared00.fact10 Shared00.fact10 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact305 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared03.fact145 fact304 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact306 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact305 Shared03.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact307 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic76 _ _ Shared00.fact9 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact308 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared03.fact191 fact307 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact309 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact308 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact310 : ¬(LocallyConnectedSpace (sp0)) :=
  have h696 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h696
  have h697 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h697
  have h695 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h695
  have h699 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h699
  have h700 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h700
  have h698 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h698
  have _h694 : Nonempty (sp1) := inferInstance
  have _h701 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact24 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact311 : ¬(DiscreteTopology (sp1)) :=
  have h707 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h707
  have h708 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h708
  have _h706 : Nonempty (Circle × Circle) := inferInstance
  propLogic32 _ _ Shared03.fact164 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact312 : ¬(Subsingleton (sp1)) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact313 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic125 _ _ _ fact312 Shared03.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact314 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact313 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact315 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h717 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h717
  have h718 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h718
  have h716 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h716
  have h720 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h720
  have h721 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h721
  have h719 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h719
  have _h715 : Nonempty (sp1) := inferInstance
  have _h722 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact40 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact316 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h727 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h727
  have h728 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h728
  have h726 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h726
  have h730 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h730
  have h731 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h731
  have h729 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h729
  have _h725 : Nonempty (sp1) := inferInstance
  have _h732 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact35 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact317 : ¬(TotallySeparatedSpace (sp0)) :=
  have h737 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h737
  have h738 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h738
  have h736 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h736
  have h740 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h740
  have h741 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h741
  have h739 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h739
  have _h735 : Nonempty (sp1) := inferInstance
  have _h742 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact41 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h747 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h747
  have h748 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h748
  have h746 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h746
  have h750 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h750
  have h751 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h751
  have h749 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h749
  have _h745 : Nonempty (sp1) := inferInstance
  have _h752 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact43 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact319 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h757 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h757
  have h758 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h758
  have h756 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h756
  have h760 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h760
  have h761 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h761
  have h759 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h759
  have _h755 : Nonempty (sp1) := inferInstance
  have _h762 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic99 _ _ _ Shared03.fact38 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact320 : ¬(DiscreteTopology (sp0)) :=
  have _h765 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic32 _ _ fact311 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact321 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h770 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h770
  have h771 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h771
  have h769 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h769
  have h773 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h773
  have h774 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h774
  have h772 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h772
  have _h768 : Nonempty (sp1) := inferInstance
  have _h775 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared03.fact36 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact322 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ Shared03.fact135 fact55 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact323 : BaireSpace (sp1) :=
  propLogic2 _ _ fact322 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp1)))
private theorem fact324 : T1Space (sp1) :=
  propLogic1 _ _ _ Shared03.fact217 fact148 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact325 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic97 _ _ _ Shared03.fact171 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact326 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h788 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h788
  have h789 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h789
  have h787 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h787
  have h791 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h791
  have h792 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h792
  have h790 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h790
  have _h786 : Nonempty (sp1) := inferInstance
  have _h793 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ fact323 fact324 fact325 Shared03.fact35 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact327 : ¬(ContractibleSpace (sp1)) :=
  propLogic99 _ _ _ fact133 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact328 : ¬(ContractibleSpace (sp0)) :=
  propLogic97 _ _ _ fact327 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact329 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic126 _ _ _ Shared03.fact167 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact330 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic126 _ _ _ fact329 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact331 : ¬(CompactSpace (sp1)) :=
  have h806 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h806
  have h807 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h807
  have _h805 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h809 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h809
  have h810 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h810
  have _h808 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared03.fact139 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact332 : ¬(CompactSpace (sp0)) :=
  have h814 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h814
  have h815 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h815
  have h813 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h813
  have h817 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h817
  have h818 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h818
  have h816 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h816
  have _h812 : Nonempty (sp1) := inferInstance
  have _h819 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ fact331 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact333 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have h825 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h825
  have h826 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h826
  have _h824 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h828 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h828
  have h829 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h829
  have _h827 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared03.fact228 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact334 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h833 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h833
  have h834 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h834
  have h832 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h832
  have h836 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h836
  have h837 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h837
  have h835 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h835
  have _h831 : Nonempty (sp1) := inferInstance
  have _h838 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic97 _ _ _ fact333 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact335 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic14 _ _ fact334 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp0)))
private theorem fact336 : SigmaCompactSpace (sp1) :=
  propLogic1 _ _ _ Shared03.fact211 fact28 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact337 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact336 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact338 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic98 _ _ _ Shared03.fact187 fact157 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact339 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic98 _ _ _ fact338 Shared03.fact33 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact340 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic99 _ _ _ Shared03.fact28 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact341 : T2Space (Circle × Circle) :=
  propLogic76 _ _ Shared02.fact337 Shared02.fact337 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact342 : T2Space (sp1) :=
  propLogic1 _ _ _ Shared03.fact218 fact341 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact343 : T2Space (sp0) :=
  propLogic1 _ _ _ fact342 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact344 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic128 _ _ _ _ fact343 fact335 fact339 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact345 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact344 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact346 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ Shared03.fact207 fact50 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact347 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact346 Shared03.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact348 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact322 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact349 : BaireSpace (sp0) :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp0)))
private theorem fact350 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic95 _ _ _ _ _ _ fact337 fact347 fact343 fact349 fact335 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact351 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact345 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact352 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h876 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h876
  have h877 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h877
  have h875 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h875
  have h879 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h879
  have h880 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h880
  have h878 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h878
  have _h874 : Nonempty (sp1) := inferInstance
  have _h881 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ Shared03.fact37 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact353 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h886 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h886
  have h887 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h887
  have h885 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h885
  have h889 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h889
  have h890 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h890
  have h888 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h888
  have _h884 : Nonempty (sp1) := inferInstance
  have _h891 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic211 _ _ _ _ _ Shared03.fact1 Shared03.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact354 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have h896 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h896
  have h897 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h897
  have _h895 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h899 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h899
  have h900 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h900
  have _h898 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared03.fact223 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact355 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h904 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h904
  have h905 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h905
  have h903 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h903
  have h907 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h907
  have h908 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h908
  have h906 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h906
  have _h902 : Nonempty (sp1) := inferInstance
  have _h909 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic125 _ _ _ fact354 Shared03.fact40 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact356 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have h914 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h914
  have h915 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h915
  have _h913 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h917 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h917
  have h918 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h918
  have _h916 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ Shared03.fact160 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact357 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h922 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h922
  have h923 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h923
  have h921 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h921
  have h925 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h925
  have h926 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h926
  have h924 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h924
  have _h920 : Nonempty (sp1) := inferInstance
  have _h927 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ fact356 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact358 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have h932 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h932
  have h933 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h933
  have _h931 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h935 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h935
  have h936 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h936
  have _h934 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ Shared03.fact165 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact359 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h940 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h940
  have h941 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h941
  have h939 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h939
  have h943 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h943
  have h944 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h944
  have h942 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h942
  have _h938 : Nonempty (sp1) := inferInstance
  have _h945 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ fact358 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact360 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have h950 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h950
  have h951 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h951
  have _h949 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h953 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h953
  have h954 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h954
  have _h952 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ Shared03.fact155 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact361 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h958 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h958
  have h959 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h959
  have h957 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h957
  have h961 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h961
  have h962 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h962
  have h960 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h960
  have _h956 : Nonempty (sp1) := inferInstance
  have _h963 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ fact360 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact362 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have h968 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h968
  have h969 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h969
  have _h967 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h971 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h971
  have h972 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h972
  have _h970 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ Shared03.fact227 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact363 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h976 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h976
  have h977 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h977
  have h975 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h975
  have h979 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h979
  have h980 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h980
  have h978 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h978
  have _h974 : Nonempty (sp1) := inferInstance
  have _h981 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic126 _ _ _ fact362 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact364 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ Shared03.fact210 fact57 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact365 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact364 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact366 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact367 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact366 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact368 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact369 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact370 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact371 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
private theorem fact372 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h993 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact373 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ _ fact368 fact372 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact374 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact373 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact375 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic20 _ _ _ fact369 fact372 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact376 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact370 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact377 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic17 _ _ _ fact367 fact376 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact378 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact379 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact370 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact380 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact379 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact381 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic17 _ _ _ fact367 fact380 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact382 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ _ fact368 fact372 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact383 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact375 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact384 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact385 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact386 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact387 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact388 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact389 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact390 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ _ fact388 fact389 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact391 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact392 : T2Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact393 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact394 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  propLogic16 _ _ _ _ _ fact392 fact393 fact391 fact366 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.WarsawCircle)))
private theorem fact395 : T1Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact396 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic15 _ _ _ _ fact367 fact395 fact372 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact397 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact398 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact397 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact399 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact400 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic24 _ _ _ fact387 fact399 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact401 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic80 _ _ _ _ _ _ fact386 fact400 fact367 fact390 fact370 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact402 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact398 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact403 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h1047 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * - 
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h1046 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact367 fact370 h1047
  exact h1046
private theorem fact405 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact406 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ _ _ fact391 fact388 fact395 fact384 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact407 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact408 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact409 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact410 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic4 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact411 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ _ fact407 fact410 fact388 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact412 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact413 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact412 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact414 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic12 _ _ _ _ fact410 fact413 fact411 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact415 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ _ Shared03.fact179 fact33 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact416 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic125 _ _ _ Shared03.fact212 fact134 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact417 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact416 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact418 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have h1074 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1074
  have h1075 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1075
  have _h1073 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1077 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1077
  have h1078 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1078
  have _h1076 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared03.fact222 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact419 : ¬(TotallySeparatedSpace (sp1)) :=
  have h1082 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1082
  have h1083 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1083
  have _h1081 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1085 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1085
  have h1086 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1086
  have _h1084 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared03.fact226 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact420 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h1090 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1090
  have h1091 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1091
  have _h1089 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1093 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1093
  have h1094 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1094
  have _h1092 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared03.fact232 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact421 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have h1098 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1098
  have h1099 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1099
  have _h1097 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1101 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1101
  have h1102 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1102
  have _h1100 : Nonempty (Circle × Circle) := inferInstance
  propLogic97 _ _ _ Shared03.fact201 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact422 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have h1106 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1106
  have h1107 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1107
  have _h1105 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1109 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1109
  have h1110 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1110
  have _h1108 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ Shared03.fact197 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact423 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have h1114 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1114
  have h1115 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1115
  have _h1113 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1117 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1117
  have h1118 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1118
  have _h1116 : Nonempty (Circle × Circle) := inferInstance
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact136 Shared03.fact217 Shared03.fact171 fact9 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact424 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic14 _ _ fact333 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp1)))
private theorem fact425 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic128 _ _ _ _ fact342 fact424 fact338 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact426 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact425 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact427 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic95 _ _ _ _ _ _ fact336 fact346 fact342 fact323 fact424 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact428 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact426 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact429 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have h1132 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1132
  have h1133 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1133
  have _h1131 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1135 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1135
  have h1136 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1136
  have _h1134 : Nonempty (Circle × Circle) := inferInstance
  propLogic126 _ _ _ Shared03.fact199 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact430 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have h1140 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1140
  have h1141 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1141
  have _h1139 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1143 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1143
  have h1144 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1144
  have _h1142 : Nonempty (Circle × Circle) := inferInstance
  propLogic211 _ _ _ _ _ fact21 fact40 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact431 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have h1148 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h1148
  have h1149 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h1149
  have _h1147 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h1151 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1151
  have h1152 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1152
  have _h1150 : Nonempty (Circle × Circle) := inferInstance
  propLogic125 _ _ _ Shared03.fact223 fact7 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact432 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic223 _ _ Shared00.fact27 Shared00.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact433 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact434 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic78 _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact435 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h1161 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1162 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic78 _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact436 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic23 _ _ _ Shared03.fact172 Shared03.fact193 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact437 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic7 _ _ fact436 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact438 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact439 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic14 _ _ fact438 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact440 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic14 _ _ fact439 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact0, fact1, fact2, fact3, fact6, fact8, fact10, fact12, fact14, fact15, fact16, fact18, fact5, fact19, fact20, fact22, fact27, fact29, fact30, fact32, fact34, fact35, fact37, fact38, fact39, fact41, fact43, fact45, fact47, fact49, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact18) (dec_false fact5) (dec_false fact19) (dec_false fact20) (dec_true fact22) (dec_true fact27) (dec_true fact29) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_false fact35) (dec_true fact37) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_true fact47) (dec_true fact49) (dec_true fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact56, fact58⟩, realises41⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact59, fact60, fact61, fact62, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact63, fact72, fact73, fact74, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact63) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_true fact77) (dec_true fact78) (dec_false fact79) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact92, fact93⟩, realises48⟩
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact94, fact95, fact96, fact97, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact98, fact107, fact108, fact109, fact111, fact112, fact113, fact114, fact116, fact117, fact118, fact119, fact120, fact123, fact122, fact124, fact125, fact126, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact98) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact123) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact128, fact129⟩, realises102⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact130, fact131, fact132, fact135, fact136, fact137, fact138, fact139, fact140, fact142, fact144, fact145, fact151, fact152, fact153, fact154, fact156, fact146, fact158, fact159, fact161, fact164, fact165, fact166, fact167, fact168, fact169, fact150, fact170, fact171, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact156) (dec_true fact146) (dec_false fact158) (dec_false fact159) (dec_true fact161) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact150) (dec_true fact170) (dec_true fact171) (dec_true fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact175, fact176⟩, realises126⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact177, fact178, fact179, fact180, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact181, fact190, fact191, fact192, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact181) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_true fact195) (dec_true fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_true fact208) (dec_true fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact210, fact211⟩, realises132⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact212, fact213, fact216, fact217, fact218, fact219, fact220, fact221, fact226, fact229, fact228, fact230, fact232, fact233, fact234, fact235, fact239, fact240, fact244, fact242, fact245, fact246, fact227, fact247, fact248, fact249, fact231, fact250, fact251, fact252, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact212) (dec_false fact213) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact226) (dec_false fact229) (dec_false fact228) (dec_false fact230) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact239) (dec_true fact240) (dec_false fact244) (dec_false fact242) (dec_false fact245) (dec_false fact246) (dec_false fact227) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact231) (dec_true fact250) (dec_true fact251) (dec_true fact252) (dec_true fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact258, fact254⟩, realises134⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact259, fact260, fact261, fact266, fact267, fact265, fact268, fact269, fact271, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact283, fact286, fact287, fact288, fact292, fact293, fact294, fact295, fact296, fact298, fact299, fact300, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact266) (dec_false fact267) (dec_false fact265) (dec_false fact268) (dec_false fact269) (dec_false fact271) (dec_false fact272) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact283) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact298) (dec_true fact299) (dec_true fact300) (dec_true fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact262, fact290⟩, realises157⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact306, fact309, fact310, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact326, fact328, fact330, fact332, fact335, fact337, fact339, fact340, fact344, fact345, fact350, fact351, fact352, fact353, fact355, fact357, fact359, fact361, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact306) (dec_true fact309) (dec_false fact310) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact326) (dec_false fact328) (dec_false fact330) (dec_false fact332) (dec_false fact335) (dec_true fact337) (dec_false fact339) (dec_false fact340) (dec_false fact344) (dec_false fact345) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_false fact361) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact348, fact365⟩, realises160⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact367, fact369, fact370, fact373, fact374, fact375, fact377, fact378, fact381, fact382, fact376, fact383, fact384, fact371, fact366, fact385, fact390, fact391, fact394, fact396, fact397, fact398, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact411, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact367) (dec_true fact369) (dec_false fact370) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact377) (dec_false fact378) (dec_false fact381) (dec_false fact382) (dec_false fact376) (dec_false fact383) (dec_true fact384) (dec_false fact371) (dec_true fact366) (dec_true fact385) (dec_true fact390) (dec_true fact391) (dec_false fact394) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_true fact407) (dec_true fact411) (dec_true fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact386, fact400⟩, realises164⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact305, fact308, fact415, fact416, fact417, fact354, fact418, fact419, fact420, fact421, fact311, fact422, fact423, fact327, fact329, fact331, fact424, fact336, fact338, fact325, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact356, fact358, fact360, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact305) (dec_true fact308) (dec_true fact415) (dec_false fact416) (dec_false fact417) (dec_false fact354) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact311) (dec_false fact422) (dec_false fact423) (dec_false fact327) (dec_false fact329) (dec_false fact331) (dec_false fact424) (dec_true fact336) (dec_false fact338) (dec_false fact325) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact356) (dec_false fact358) (dec_false fact360) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact322, fact364⟩, realises167⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact304, fact307, fact33, fact432, fact433, fact7, fact9, fact11, fact13, fact141, fact143, fact17, fact4, fact133, fact434, fact21, fact155, fact28, fact157, fact31, fact160, fact163, fact36, fact162, fact435, fact40, fact42, fact44, fact46, fact48, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact304) (dec_true fact307) (dec_true fact33) (dec_false fact432) (dec_false fact433) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact141) (dec_false fact143) (dec_false fact17) (dec_false fact4) (dec_false fact133) (dec_false fact434) (dec_true fact21) (dec_true fact155) (dec_true fact28) (dec_false fact157) (dec_false fact31) (dec_true fact160) (dec_true fact163) (dec_true fact36) (dec_true fact162) (dec_false fact435) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_true fact46) (dec_true fact48) (dec_true fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact55, fact57⟩, realises169⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared03.fact141, Shared03.fact189, Shared03.fact174, fact436, fact437, Shared03.fact194, Shared03.fact220, Shared03.fact224, Shared03.fact230, Shared01.fact351, Shared03.fact193, Shared03.fact219, Shared01.fact338, Shared01.fact330, Shared03.fact140, Shared03.fact130, fact115, Shared01.fact346, Shared01.fact347, Shared01.fact342, fact438, fact439, Shared03.fact192, fact440, Shared01.fact350, Shared01.fact326, Shared01.fact332, Shared01.fact334, Shared01.fact337, Shared01.fact333, Shared01.fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared03.fact141) (dec_true Shared03.fact189) (dec_true Shared03.fact174) (dec_false fact436) (dec_false fact437) (dec_false Shared03.fact194) (dec_false Shared03.fact220) (dec_false Shared03.fact224) (dec_false Shared03.fact230) (dec_false Shared01.fact351) (dec_false Shared03.fact193) (dec_false Shared03.fact219) (dec_true Shared01.fact338) (dec_true Shared01.fact330) (dec_true Shared03.fact140) (dec_true Shared03.fact130) (dec_true fact115) (dec_true Shared01.fact346) (dec_false Shared01.fact347) (dec_false Shared01.fact342) (dec_false fact438) (dec_false fact439) (dec_false Shared03.fact192) (dec_false fact440) (dec_false Shared01.fact350) (dec_true Shared01.fact326) (dec_true Shared01.fact332) (dec_true Shared01.fact334) (dec_true Shared01.fact337) (dec_true Shared01.fact333) (dec_true Shared01.fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared03.fact132, Shared03.fact208⟩, realises187⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
