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
private theorem fact0 : ¬(PreconnectedSpace (sp6)) :=
  have _h2 : Nonempty (ℕ → ℝ) := inferInstance
  have _h3 : Nonempty unitInterval := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h6 : Nonempty (ℕ → ℝ) := inferInstance
  have _h7 : Nonempty unitInterval := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact2 : LocallyConnectedSpace (sp6) :=
  propLogic60 _ _ _ Shared01.fact333 Shared03.fact170 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact3 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact4 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic63 _ _ _ Shared01.fact324 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact5 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact335 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact344 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact8 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact346 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact9 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact338 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact11 : ¬(DiscreteTopology (sp6)) :=
  propLogic63 _ _ _ Shared01.fact322 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact336 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact13 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact14 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact15 : ¬(CompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact300 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact16 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact328 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact17 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact341 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact431 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact19 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic81 _ _ _ Shared01.fact326 Shared01.fact425 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h46 : Nonempty (ℕ → ℝ) := inferInstance
  have _h47 : Nonempty unitInterval := inferInstance
  propLogic251 _ _ _ _ _ Shared01.fact328 Shared01.fact427 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact22 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic151 _ _ _ _ _ _ _ _ _ _ Shared01.fact340 Shared03.fact203 Shared01.fact325 Shared01.fact427 Shared03.fact188 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact23 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact24 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic82 _ _ _ Shared01.fact337 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact25 : SecondCountableTopology (sp6) :=
  propLogic60 _ _ _ Shared01.fact311 Shared03.fact142 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic63 _ _ _ Shared01.fact323 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h62 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h57 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic8 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact25 fact26 h62
  exact h57
private theorem fact28 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact319 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact29 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact318 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact30 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact313 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact312 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic60 _ _ _ Shared01.fact303 Shared03.fact127 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact33 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic60 _ _ _ Shared01.fact340 Shared03.fact203 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact34 : PreconnectedSpace (Circle × Circle) :=
  propLogic52 _ _ Shared00.fact77 Shared00.fact77 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact35 : PreconnectedSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact140 fact34 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact36 : PreconnectedSpace (sp0) :=
  propLogic13 _ _ _ fact35 Shared02.fact204 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact37 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic52 _ _ Shared00.fact76 Shared00.fact76 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact187 fact37 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic13 _ _ _ fact38 Shared02.fact264 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact40 : ¬(LocallyConnectedSpace (sp0)) :=
  have h90 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h90
  have h91 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h91
  have h89 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h89
  have h93 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h93
  have h94 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h94
  have h92 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h92
  have _h88 : Nonempty (sp1) := inferInstance
  have _h95 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact237 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact41 : ¬(DiscreteTopology (sp1)) :=
  have h101 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h101
  have h102 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h102
  have _h100 : Nonempty (Circle × Circle) := inferInstance
  propLogic80 _ _ Shared03.fact158 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact42 : ¬(Subsingleton (sp1)) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact43 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic110 _ _ _ fact42 Shared02.fact265 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact44 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact45 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h111 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h111
  have h112 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h112
  have h110 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h110
  have h114 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h114
  have h115 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h115
  have h113 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h113
  have _h109 : Nonempty (sp1) := inferInstance
  have _h116 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact266 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact46 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h121 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h121
  have h122 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h122
  have h120 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h120
  have h124 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h124
  have h125 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h125
  have h123 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h123
  have _h119 : Nonempty (sp1) := inferInstance
  have _h126 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact239 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact47 : ¬(TotallySeparatedSpace (sp0)) :=
  have h131 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h131
  have h132 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h132
  have h130 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h130
  have h134 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h134
  have h135 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h135
  have h133 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h133
  have _h129 : Nonempty (sp1) := inferInstance
  have _h136 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact268 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h141 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h141
  have h142 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h142
  have h140 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h140
  have h144 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h144
  have h145 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h145
  have h143 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h143
  have _h139 : Nonempty (sp1) := inferInstance
  have _h146 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared02.fact273 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h151 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h151
  have h152 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h152
  have h150 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h150
  have h154 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h154
  have h155 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h155
  have h153 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h153
  have _h149 : Nonempty (sp1) := inferInstance
  have _h156 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic66 _ _ _ Shared01.fact96 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact50 : ¬(DiscreteTopology (sp0)) :=
  have _h159 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic80 _ _ fact41 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact51 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h164 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h164
  have h165 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h165
  have h163 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h163
  have h167 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h167
  have h168 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h168
  have h166 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h166
  have _h162 : Nonempty (sp1) := inferInstance
  have _h169 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic113 _ _ _ Shared02.fact253 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact52 : LocallyCompactSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact417 Shared02.fact417 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact53 : TopologyByExample.SoberSpace Circle :=
  propLogic0 _ _ Shared02.fact392 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
private theorem fact54 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic52 _ _ fact53 fact53 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact55 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Circle × Circle)))
private theorem fact56 : BaireSpace (sp1) :=
  have h182 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h182
  have h183 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h183
  have _h181 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h185 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h185
  have h186 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h186
  have _h184 : Nonempty (Circle × Circle) := inferInstance
  propLogic234 _ _ _ _ _ _ _ Shared03.fact131 fact52 fact55 («conditional_rule.product-baire-transfers» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact57 : T1Space (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact393 Shared02.fact393 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact58 : T1Space (sp1) :=
  propLogic13 _ _ _ Shared03.fact213 fact57 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact59 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic68 _ _ _ Shared03.fact165 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact60 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h196 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h196
  have h197 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h197
  have h195 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h195
  have h199 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h199
  have h200 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h200
  have h198 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h198
  have _h194 : Nonempty (sp1) := inferInstance
  have _h201 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ fact56 fact58 fact59 Shared02.fact239 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact61 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact62 : ¬(ContractibleSpace (sp1)) :=
  propLogic66 _ _ _ fact61 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact63 : ¬(ContractibleSpace (sp0)) :=
  propLogic68 _ _ _ fact62 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact64 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic111 _ _ _ Shared03.fact161 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact65 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic111 _ _ _ fact64 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact66 : ¬(CompactSpace (sp1)) :=
  have h214 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h214
  have h215 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h215
  have _h213 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h217 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h217
  have h218 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h218
  have _h216 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact134 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact67 : ¬(CompactSpace (sp0)) :=
  have h222 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h222
  have h223 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h223
  have h221 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h221
  have h225 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h225
  have h226 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h226
  have h224 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h224
  have _h220 : Nonempty (sp1) := inferInstance
  have _h227 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic68 _ _ _ fact66 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact68 : ¬(LocallyCompactSpace (sp1)) :=
  have h232 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h232
  have h233 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h233
  have _h231 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h235 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h235
  have h236 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h236
  have _h234 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact167 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact69 : ¬(LocallyCompactSpace (sp0)) :=
  have h240 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h240
  have h241 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h241
  have h239 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h239
  have h243 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h243
  have h244 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h244
  have h242 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h242
  have _h238 : Nonempty (sp1) := inferInstance
  have _h245 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ fact68 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact70 : SigmaCompactSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact390 Shared02.fact390 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact71 : SigmaCompactSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact207 fact70 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact72 : SigmaCompactSpace (sp0) :=
  propLogic13 _ _ _ fact71 Shared02.fact212 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic54 _ _ Shared00.fact104 Shared00.fact104 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic101 _ _ _ Shared03.fact183 fact73 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact75 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic101 _ _ _ fact74 Shared01.fact91 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact76 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic66 _ _ _ Shared01.fact85 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact77 : ¬(WeaklyLocallyCompactSpace (sp1)) :=
  have h265 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h265
  have h266 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h266
  have _h264 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h268 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h268
  have h269 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h269
  have _h267 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact78 : ¬(WeaklyLocallyCompactSpace (sp0)) :=
  have h273 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h273
  have h274 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h274
  have h272 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h272
  have h276 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h276
  have h277 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h277
  have h275 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h275
  have _h271 : Nonempty (sp1) := inferInstance
  have _h278 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic68 _ _ _ fact77 («conditional_rule.product-weakly-locally-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic114 _ _ _ fact78 fact75 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h2 := h2))
private theorem fact80 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact81 : SecondCountableTopology (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact399 Shared02.fact399 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact82 : SecondCountableTopology (sp1) :=
  propLogic13 _ _ _ Shared03.fact202 fact81 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact83 : SecondCountableTopology (sp0) :=
  propLogic13 _ _ _ fact82 Shared02.fact207 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : T2Space (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact392 Shared02.fact392 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact85 : T2Space (sp1) :=
  propLogic13 _ _ _ Shared03.fact214 fact84 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact86 : T2Space (sp0) :=
  propLogic13 _ _ _ fact85 Shared02.fact191 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : BaireSpace (sp0) :=
  have h299 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h299
  have h300 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h300
  have h298 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h298
  have h302 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h302
  have h303 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h303
  have h301 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h301
  have _h297 : Nonempty (sp1) := inferInstance
  have _h304 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic234 _ _ _ _ _ _ _ fact56 Shared02.fact248 Shared01.fact101 («conditional_rule.product-baire-transfers» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ _ _ _ fact72 fact83 fact86 fact87 fact69 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact89 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h312 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h312
  have h313 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h313
  have h311 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h311
  have h315 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h315
  have h316 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h316
  have h314 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h314
  have _h310 : Nonempty (sp1) := inferInstance
  have _h317 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic113 _ _ _ Shared01.fact95 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact91 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h322 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h322
  have h323 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h323
  have h321 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h321
  have h325 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h325
  have h326 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h326
  have h324 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h324
  have _h320 : Nonempty (sp1) := inferInstance
  have _h327 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic216 _ _ _ _ _ Shared02.fact177 Shared02.fact242 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact92 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have h332 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h332
  have h333 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h333
  have _h331 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h335 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h335
  have h336 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h336
  have _h334 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact219 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact93 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h340 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h340
  have h341 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h341
  have h339 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h339
  have h343 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h343
  have h344 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h344
  have h342 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h342
  have _h338 : Nonempty (sp1) := inferInstance
  have _h345 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic110 _ _ _ fact92 Shared02.fact266 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact94 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have h350 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h350
  have h351 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h351
  have _h349 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h353 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h353
  have h354 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h354
  have _h352 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact154 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact95 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h358 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h358
  have h359 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h359
  have h357 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h357
  have h361 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h361
  have h362 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h362
  have h360 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h360
  have _h356 : Nonempty (sp1) := inferInstance
  have _h363 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ fact94 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact96 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have h368 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h368
  have h369 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h369
  have _h367 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h371 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h371
  have h372 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h372
  have _h370 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact159 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact97 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h376 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h376
  have h377 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h377
  have h375 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h375
  have h379 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h379
  have h380 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h380
  have h378 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h378
  have _h374 : Nonempty (sp1) := inferInstance
  have _h381 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ fact96 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact98 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have h386 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h386
  have h387 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h387
  have _h385 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h389 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h389
  have h390 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h390
  have _h388 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact149 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact99 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h394 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h394
  have h395 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h395
  have h393 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h393
  have h397 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h397
  have h398 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h398
  have h396 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h396
  have _h392 : Nonempty (sp1) := inferInstance
  have _h399 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ fact98 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact100 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have h404 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h404
  have h405 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h405
  have _h403 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h407 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h407
  have h408 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h408
  have _h406 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact223 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact101 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h412 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h412
  have h413 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h413
  have h411 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h411
  have h415 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h415
  have h416 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h416
  have h414 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h414
  have _h410 : Nonempty (sp1) := inferInstance
  have _h417 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic111 _ _ _ fact100 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact102 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact385 Shared02.fact385 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact130 fact102 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact104 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic13 _ _ _ fact103 Shared02.fact184 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact421 Shared02.fact421 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact106 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact205 fact105 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact107 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic13 _ _ _ fact106 Shared02.fact258 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic52 _ _ Shared00.fact103 Shared00.fact103 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact109 : LocallyConnectedSpace (sp1) :=
  propLogic13 _ _ _ Shared03.fact175 fact108 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact110 : ¬(Subsingleton (Circle × Circle)) :=
  have h438 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h438
  have h439 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h439
  have _h437 : Nonempty (Circle × Circle) := inferInstance
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact111 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic110 _ _ _ Shared03.fact208 fact110 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact112 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact113 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have h446 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h446
  have h447 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h447
  have _h445 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h449 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h449
  have h450 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h450
  have _h448 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp1)) :=
  have h454 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h454
  have h455 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h455
  have _h453 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h457 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h457
  have h458 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h458
  have _h456 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact222 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h462 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h462
  have h463 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h463
  have _h461 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h465 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h465
  have h466 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h466
  have _h464 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact228 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have h470 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h470
  have h471 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h471
  have _h469 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h473 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h473
  have h474 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h474
  have _h472 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact197 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact117 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have h478 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h478
  have h479 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h479
  have _h477 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h481 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h481
  have h482 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h482
  have _h480 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact193 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact118 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h486 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h487 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic51 _ _ Shared00.fact109 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact119 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have h490 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h490
  have h491 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h491
  have _h489 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h493 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h493
  have h494 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h494
  have _h492 : Nonempty (Circle × Circle) := inferInstance
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact131 Shared03.fact213 Shared03.fact165 fact118 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic114 _ _ _ fact77 fact74 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h2 := h2))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact122 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ _ _ _ fact71 fact82 fact85 fact56 fact68 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have h506 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h506
  have h507 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h507
  have _h505 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h509 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h509
  have h510 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h510
  have _h508 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact195 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact125 : CompactSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact383 Shared02.fact383 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact126 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h516 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h517 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic252 _ _ _ Shared02.fact383 Shared02.fact413 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact127 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have h520 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h520
  have h521 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h521
  have _h519 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h523 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h523
  have h524 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h524
  have _h522 : Nonempty (Circle × Circle) := inferInstance
  propLogic216 _ _ _ _ _ fact125 fact126 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact128 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h528 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h529 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic51 _ _ Shared00.fact110 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact129 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have h532 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h532
  have h533 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h533
  have _h531 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h535 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h535
  have h536 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h536
  have _h534 : Nonempty (Circle × Circle) := inferInstance
  propLogic110 _ _ _ Shared03.fact219 fact128 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact130 : ¬(PreconnectedSpace (sp3)) :=
  have h540 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h540
  have h541 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h541
  have _h539 : Nonempty (Circle × Circle) := inferInstance
  have _h542 : Nonempty (ℕ → Bool) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h546 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h546
  have h547 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h547
  have _h545 : Nonempty (Circle × Circle) := inferInstance
  have _h548 : Nonempty (ℕ → Bool) := inferInstance
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact132 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact251 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact133 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact134 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact135 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic68 _ _ _ fact134 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact136 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact137 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic68 _ _ _ fact128 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic68 _ _ _ fact118 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact139 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h564 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h565 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic51 _ _ Shared00.fact111 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact140 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic68 _ _ _ fact139 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact141 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h570 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h571 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic51 _ _ Shared00.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic68 _ _ _ fact141 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact143 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact255 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact144 : ¬(DiscreteTopology (sp3)) :=
  propLogic66 _ _ _ Shared02.fact224 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact145 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h580 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h581 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic55 _ _ Shared00.fact105 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact146 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic68 _ _ _ fact145 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact147 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact131 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact148 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact130 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact149 : CompactSpace (sp3) :=
  propLogic67 _ _ _ fact125 Shared02.fact176 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact150 : LocallyCompactSpace (sp3) :=
  propLogic67 _ _ _ fact52 Shared02.fact247 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact151 : SigmaCompactSpace (sp3) :=
  propLogic67 _ _ _ fact70 Shared02.fact260 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact152 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact369 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact153 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic51 _ _ Shared02.fact415 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic101 _ _ _ fact153 Shared02.fact236 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact155 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h602 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h602
  have h603 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h603
  have _h601 : Nonempty (Circle × Circle) := inferInstance
  have _h604 : Nonempty (ℕ → Bool) := inferInstance
  propLogic253 _ _ _ fact108 Shared02.fact251 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact156 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact155 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact157 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact158 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic13 _ _ _ fact157 Shared02.fact388 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact160 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic113 _ _ _ Shared01.fact196 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact161 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic140 _ _ _ _ _ fact125 Shared02.fact176 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact163 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic68 _ _ _ fact162 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact164 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact165 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic68 _ _ _ fact164 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact166 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact167 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic67 _ _ _ fact166 Shared02.fact406 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact168 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact400 Shared02.fact400 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact169 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic67 _ _ _ fact168 Shared02.fact211 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact170 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic254 _ _ _ _ _ Shared02.fact383 Shared02.fact392 Shared02.fact425 Shared02.fact383 Shared02.fact392 Shared02.fact425 Shared02.fact399 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact171 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact172 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic19 _ _ _ _ fact81 fact171 fact168 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact173 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic67 _ _ _ fact172 Shared02.fact430 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact174 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic67 _ _ _ fact102 Shared02.fact181 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact175 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic67 _ _ _ fact105 Shared02.fact202 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact176 : ¬(PreconnectedSpace (sp2)) :=
  have h641 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h641
  have h642 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h642
  have h640 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h640
  have _h639 : Nonempty (sp3) := inferInstance
  have h644 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h644
  have _h643 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h644
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact177 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h649 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h649
  have h650 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h650
  have h648 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h648
  have _h647 : Nonempty (sp3) := inferInstance
  have h652 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h652
  have _h651 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h652
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact178 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic68 _ _ _ fact132 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact180 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic68 _ _ _ fact135 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact180 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact182 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic68 _ _ _ fact137 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact183 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic68 _ _ _ fact138 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact184 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic68 _ _ _ fact140 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic68 _ _ _ fact142 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic68 _ _ _ fact143 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact187 : ¬(DiscreteTopology (sp2)) :=
  propLogic68 _ _ _ fact144 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic68 _ _ _ fact146 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact189 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact190 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact191 : CompactSpace (sp2) :=
  propLogic67 _ _ _ fact149 Shared03.fact40 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact192 : LocallyCompactSpace (sp2) :=
  propLogic67 _ _ _ fact150 Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact193 : SigmaCompactSpace (sp2) :=
  propLogic67 _ _ _ fact151 Shared03.fact69 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic66 _ _ _ Shared03.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact195 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic69 _ _ _ Shared03.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact196 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h693 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h693
  have h694 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h694
  have h692 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h692
  have _h691 : Nonempty (sp3) := inferInstance
  have h696 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h696
  have _h695 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h696
    exact (inferInstance))
  propLogic119 _ _ _ fact132 Shared03.fact60 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact198 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic13 _ _ _ fact158 Shared03.fact48 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact199 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact200 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic113 _ _ _ Shared03.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact201 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic140 _ _ _ _ _ fact149 Shared03.fact40 fact161 («conditional_rule.sum-linearly-orderable-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic68 _ _ _ fact163 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
private theorem fact203 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic68 _ _ _ fact165 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact204 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ _ fact167 Shared03.fact52 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact205 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic67 _ _ _ fact169 Shared03.fact50 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact206 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic67 _ _ _ fact173 Shared03.fact75 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact207 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic67 _ _ _ fact174 Shared03.fact37 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact208 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic67 _ _ _ fact175 Shared03.fact68 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
private theorem fact209 : ¬(PreconnectedSpace (sp5)) :=
  have h724 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h724
  have h725 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h725
  have _h723 : Nonempty (Circle × Circle) := inferInstance
  have h727 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h727
  have _h726 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h727
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact210 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h731 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h731
  have h732 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h732
  have _h730 : Nonempty (Circle × Circle) := inferInstance
  have h734 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h734
  have _h733 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h734
    exact (inferInstance))
  propLogic61 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact211 : LocallyConnectedSpace (sp5) :=
  propLogic60 _ _ _ fact108 Shared03.fact60 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact212 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact213 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic63 _ _ _ fact134 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact214 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact213 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact215 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic63 _ _ _ fact128 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact216 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic63 _ _ _ fact118 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact217 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic63 _ _ _ fact139 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic63 _ _ _ fact141 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact219 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h754 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h755 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic51 _ _ Shared00.fact107 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact220 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic63 _ _ _ fact219 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact221 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h760 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic44 _ _ Shared02.fact414 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact222 : ¬(DiscreteTopology (sp5)) :=
  propLogic63 _ _ _ fact221 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact223 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic63 _ _ _ fact145 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact224 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact225 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact209 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact226 : CompactSpace (sp5) :=
  propLogic60 _ _ _ fact125 Shared03.fact40 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact227 : LocallyCompactSpace (sp5) :=
  propLogic60 _ _ _ fact52 Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact228 : SigmaCompactSpace (sp5) :=
  propLogic60 _ _ _ fact70 Shared03.fact69 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact229 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact62 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact230 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic65 _ _ _ Shared03.fact56 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact231 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h781 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h781
  have h782 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h782
  have _h780 : Nonempty (Circle × Circle) := inferInstance
  have h784 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h784
  have _h783 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h784
    exact (inferInstance))
  propLogic139 _ _ _ _ _ fact118 Shared03.fact63 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact232 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact231 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact233 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic62 _ _ _ fact157 Shared03.fact48 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact234 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact235 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic83 _ _ _ Shared03.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact236 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ fact125 Shared03.fact40 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact237 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic63 _ _ _ fact162 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact238 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic63 _ _ _ fact164 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact239 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact166 Shared03.fact52 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact240 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact168 Shared03.fact50 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact241 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic60 _ _ _ fact172 Shared03.fact75 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact242 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic60 _ _ _ fact102 Shared03.fact37 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact243 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic60 _ _ _ fact105 Shared03.fact68 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact244 : ¬(PreconnectedSpace (sp4)) :=
  have h812 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h812
  have _h811 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h812
    exact (inferInstance))
  have h814 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h814
  have h815 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h815
  have _h813 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact44 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact245 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h819 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h819
  have _h818 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h819
    exact (inferInstance))
  have h821 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h821
  have h822 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h822
  have _h820 : Nonempty (Circle × Circle) := inferInstance
  propLogic68 _ _ _ Shared03.fact45 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact246 : LocallyConnectedSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact60 fact108 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact247 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic110 _ _ _ Shared03.fact43 fact110 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact248 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact247 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact249 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h832 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h832
  have _h831 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h832
    exact (inferInstance))
  have h834 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h834
  have h835 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h835
  have _h833 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact128 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact250 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h839 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h839
  have _h838 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h839
    exact (inferInstance))
  have h841 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h841
  have h842 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h842
  have _h840 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact118 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(TotallySeparatedSpace (sp4)) :=
  have h846 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h846
  have _h845 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h846
    exact (inferInstance))
  have h848 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h848
  have h849 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h849
  have _h847 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact139 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h853 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h853
  have _h852 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h853
    exact (inferInstance))
  have h855 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h855
  have h856 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h856
  have _h854 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact141 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h860 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h860
  have _h859 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h860
    exact (inferInstance))
  have h862 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h862
  have h863 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h863
  have _h861 : Nonempty (Circle × Circle) := inferInstance
  propLogic66 _ _ _ fact219 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(DiscreteTopology (sp4)) :=
  have h867 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h867
  have _h866 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h867
    exact (inferInstance))
  propLogic80 _ _ fact221 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h871 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h871
  have _h870 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h871
    exact (inferInstance))
  have h873 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h873
  have h874 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h874
  have _h872 : Nonempty (Circle × Circle) := inferInstance
  propLogic113 _ _ _ fact145 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact256 : SigmaCompactSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact69 fact70 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact257 : RegularSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact391 Shared02.fact391 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact258 : RegularSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact65 fact257 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact259 : T1Space (sp4) :=
  propLogic13 _ _ _ Shared03.fact72 fact57 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h887 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h887
  have _h886 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h887
    exact (inferInstance))
  have h889 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h889
  have h890 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h890
  have _h888 : Nonempty (Circle × Circle) := inferInstance
  propLogic113 _ _ _ fact164 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic104 _ _ _ _ _ fact256 fact258 fact259 fact260 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact262 : ¬(ContractibleSpace (sp4)) :=
  propLogic68 _ _ _ Shared03.fact46 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact263 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic111 _ _ _ Shared03.fact53 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact264 : CompactSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact40 fact125 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact265 : LocallyCompactSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact59 fact52 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact266 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic101 _ _ _ Shared03.fact62 fact73 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact267 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic66 _ _ _ fact153 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact268 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic52 _ _ Shared02.fact412 Shared02.fact412 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact269 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact58 fact268 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact270 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact271 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact272 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact39 fact271 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact273 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic232 _ _ _ _ _ Shared03.fact36 fact157 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact274 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic13 _ _ _ Shared03.fact33 fact270 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact275 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h919 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h919
  have _h918 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h919
    exact (inferInstance))
  have h921 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h921
  have h922 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h922
  have _h920 : Nonempty (Circle × Circle) := inferInstance
  propLogic111 _ _ _ Shared03.fact66 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact276 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h926 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h926
  have _h925 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h926
    exact (inferInstance))
  have h928 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h928
  have h929 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h929
  have _h927 : Nonempty (Circle × Circle) := inferInstance
  propLogic216 _ _ _ _ _ fact125 fact126 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact277 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h933 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h933
  have _h932 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h933
    exact (inferInstance))
  have h935 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h935
  have h936 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h936
  have _h934 : Nonempty (Circle × Circle) := inferInstance
  propLogic113 _ _ _ fact162 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact278 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic233 _ _ _ _ _ _ _ _ Shared03.fact36 fact166 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact50 fact168 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact280 : SecondCountableTopology (sp4) :=
  propLogic13 _ _ _ Shared03.fact67 fact81 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact281 : CompletelyNormalSpace (sp4) :=
  have h947 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h947
  have _h946 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h947
    exact (inferInstance))
  propLogic77 _ _ _ Shared03.fact36 fact171 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact282 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic19 _ _ _ _ fact280 fact281 fact279 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact283 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact37 fact102 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact284 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic13 _ _ _ Shared03.fact68 fact105 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact285 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic225 _ _ Shared00.fact96 Shared00.fact96 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact286 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact287 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic55 _ _ Shared00.fact97 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact288 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h961 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h962 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic55 _ _ Shared00.fact106 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact289 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact290 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact291 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact292 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact293 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact294 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact296 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic36 _ _ _ fact294 fact295 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact297 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact296 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact298 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact299 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact298 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact300 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact301 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic30 _ _ _ fact289 fact300 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact302 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic53 _ _ _ fact293 fact301 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact303 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact304 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact305 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact306 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact307 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact290 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact308 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact309 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact310 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact311 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact312 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact313 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic58 _ _ _ _ _ fact294 fact312 fact311 fact308 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact314 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact315 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact316 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic28 _ _ _ _ fact289 fact314 fact315 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact317 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact318 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact319 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact320 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic85 _ _ _ fact293 fact319 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact321 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic21 _ _ _ fact293 fact320 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact322 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic76 _ _ _ _ _ fact289 fact321 fact312 fact317 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact323 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact324 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h1015 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h1014 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic53 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact289 fact291 h1015
  exact h1014
private theorem fact326 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact327 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact328 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic20 _ _ _ _ _ fact311 fact327 fact314 fact306 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact329 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact330 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic22 _ _ _ _ fact329 fact321 fact327 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact331 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact332 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact333 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic19 _ _ _ _ fact321 fact332 fact330 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact334 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact335 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact336 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact337 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact338 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact339 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
private theorem fact340 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1036 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic5 _ _ fact339 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact341 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic53 _ _ _ fact336 fact340 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact342 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact343 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic57 _ _ _ fact337 fact340 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact344 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact345 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic30 _ _ _ fact335 fact344 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact346 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact345 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact347 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic5 _ _ fact338 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact348 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact347 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact349 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic30 _ _ _ fact335 fact348 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact350 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic10 _ _ _ fact336 fact340 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact351 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact343 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact352 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact353 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact354 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact355 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact356 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact357 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact358 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic13 _ _ _ fact356 fact357 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact359 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact360 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact361 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact362 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  propLogic58 _ _ _ _ _ fact360 fact361 fact359 fact334 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.WarsawCircle)))
private theorem fact363 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact364 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic28 _ _ _ _ fact335 fact363 fact340 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact365 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact366 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact367 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact359 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact368 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic85 _ _ _ fact355 fact367 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact369 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic105 _ _ _ _ _ _ fact354 fact368 fact335 fact358 fact338 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact370 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact371 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h1090 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * - 
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h1089 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic53 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact335 fact338 h1090
  exact h1089
private theorem fact373 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact374 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic20 _ _ _ _ _ fact359 fact356 fact363 fact352 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact375 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact376 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact377 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact378 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic21 _ _ _ fact376 fact377 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact379 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic22 _ _ _ _ fact375 fact378 fact356 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact380 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact381 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact382 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic19 _ _ _ _ fact378 fact381 fact379 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact383 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact384 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact383 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact385 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact386 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact387 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact388 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact383 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact389 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact388 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact390 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact391 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact392 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact391 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact393 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact394 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact395 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact396 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact395 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact397 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic13 _ _ _ fact394 fact396 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact398 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact399 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact400 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact401 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact402 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact403 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact404 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact405 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic255 _ _ _ _ _ _ _ fact397 fact398 fact400 fact402 fact403 fact404 (fun _ h2 _ _ _ h6 ↦ «conditional_rule.lc-noncompact-zero-dim-2nd-t1-no-iso-implies-cdh» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h2 := h2) (h6 := h6))
private theorem fact406 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact407 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic23 _ _ _ fact385 fact406 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact408 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact409 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact410 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact384 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact411 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic5 _ _ fact383 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact412 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact395 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact413 : BaireSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic13 _ _ _ fact394 fact396 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact414 : ¬(Subsingleton TopologyByExample.ClosedRealRaySums.Space) :=
  have _h1155 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  propLogic5 _ _ fact403 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact415 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic35 _ _ _ _ _ fact401 fact413 fact412 fact414 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact416 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact417 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact416 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact418 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic6 _ _ fact417 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact419 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact420 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact421 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact422 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact423 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h1170 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h1169 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact420 h1170
    exact h1169
private theorem fact425 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic19 _ _ _ _ fact400 fact424 fact423 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact426 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic13 _ _ _ fact393 fact396 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact427 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic86 _ _ fact404 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact428 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic26 _ _ _ Shared03.fact168 Shared03.fact189 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact429 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic5 _ _ fact428 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact430 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact431 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic6 _ _ fact430 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact432 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic6 _ _ fact431 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact0, fact1, fact2, fact3, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact4, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact27, fact26, fact28, fact29, fact30, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact0) (dec_false fact1) (dec_true fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact4) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact27) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact32, fact33⟩, realises3⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact36, fact39, fact40, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact60, fact63, fact65, fact67, fact69, fact72, fact75, fact76, fact79, fact80, fact88, fact89, fact90, fact91, fact93, fact95, fact97, fact99, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact36) (dec_true fact39) (dec_false fact40) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact60) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_true fact72) (dec_false fact75) (dec_false fact76) (dec_false fact79) (dec_false fact80) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact104, fact107⟩, realises11⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact35, fact38, fact109, fact111, fact112, fact92, fact113, fact114, fact115, fact116, fact41, fact117, fact119, fact62, fact64, fact66, fact68, fact71, fact74, fact59, fact120, fact121, fact122, fact123, fact124, fact127, fact129, fact94, fact96, fact98, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact35) (dec_true fact38) (dec_true fact109) (dec_false fact111) (dec_false fact112) (dec_false fact92) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact41) (dec_false fact117) (dec_false fact119) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_true fact71) (dec_false fact74) (dec_false fact59) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact127) (dec_false fact129) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact103, fact106⟩, realises13⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact130, fact131, fact132, fact133, fact136, fact137, fact138, fact140, fact142, fact143, fact144, fact146, fact135, fact147, fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact156, fact158, fact159, fact160, fact161, fact163, fact165, fact167, fact169, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact146) (dec_false fact135) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_true fact169) (dec_true fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact174, fact175⟩, realises88⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact176, fact177, fact178, fact179, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact180, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact180) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact207, fact208⟩, realises92⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact209, fact210, fact211, fact212, fact214, fact215, fact216, fact217, fact218, fact220, fact222, fact223, fact213, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact223) (dec_false fact213) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_true fact240) (dec_true fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact242, fact243⟩, realises93⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact261, fact262, fact263, fact264, fact265, fact256, fact266, fact267, fact269, fact272, fact273, fact274, fact275, fact276, fact277, fact260, fact278, fact279, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_true fact256) (dec_false fact266) (dec_false fact267) (dec_true fact269) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact260) (dec_true fact278) (dec_true fact279) (dec_true fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact283, fact284⟩, realises98⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact34, fact37, fact108, fact285, fact286, fact128, fact118, fact139, fact141, fact219, fact221, fact145, fact134, fact61, fact287, fact125, fact52, fact70, fact73, fact153, fact268, fact271, fact157, fact270, fact288, fact126, fact162, fact164, fact166, fact168, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact34) (dec_true fact37) (dec_true fact108) (dec_false fact285) (dec_false fact286) (dec_false fact128) (dec_false fact118) (dec_false fact139) (dec_false fact141) (dec_false fact219) (dec_false fact221) (dec_false fact145) (dec_false fact134) (dec_false fact61) (dec_false fact287) (dec_true fact125) (dec_true fact52) (dec_true fact70) (dec_false fact73) (dec_false fact153) (dec_true fact268) (dec_true fact271) (dec_true fact157) (dec_true fact270) (dec_false fact288) (dec_false fact126) (dec_false fact162) (dec_false fact164) (dec_true fact166) (dec_true fact168) (dec_true fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact102, fact105⟩, realises99⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact289, fact290, fact291, fact296, fact297, fact295, fact298, fact299, fact301, fact302, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact313, fact316, fact317, fact318, fact322, fact323, fact324, fact325, fact326, fact328, fact329, fact330, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact296) (dec_false fact297) (dec_false fact295) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_false fact313) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_true fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact292, fact320⟩, realises110⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact335, fact337, fact338, fact341, fact342, fact343, fact345, fact346, fact349, fact350, fact344, fact351, fact352, fact339, fact334, fact353, fact358, fact359, fact362, fact364, fact365, fact366, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact379, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact335) (dec_true fact337) (dec_false fact338) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact345) (dec_false fact346) (dec_false fact349) (dec_false fact350) (dec_false fact344) (dec_false fact351) (dec_true fact352) (dec_false fact339) (dec_true fact334) (dec_true fact353) (dec_true fact358) (dec_true fact359) (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_true fact379) (dec_true fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact354, fact368⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact383, fact384, fact387, fact388, fact389, fact390, fact391, fact392, fact405, fact407, fact406, fact408, fact409, fact410, fact411, fact398, fact397, fact412, fact415, fact403, fact416, fact417, fact404, fact418, fact419, fact420, fact399, fact421, fact422, fact423, fact425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact383) (dec_false fact384) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact405) (dec_false fact407) (dec_false fact406) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact398) (dec_true fact397) (dec_true fact412) (dec_false fact415) (dec_false fact403) (dec_false fact416) (dec_false fact417) (dec_false fact404) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_true fact399) (dec_true fact421) (dec_true fact422) (dec_true fact423) (dec_true fact425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact426, fact427⟩, realises161⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared03.fact136, Shared03.fact185, Shared03.fact170, fact428, fact429, Shared03.fact190, Shared03.fact216, Shared03.fact220, Shared03.fact226, Shared01.fact435, Shared03.fact189, Shared03.fact215, Shared01.fact421, Shared01.fact414, Shared03.fact135, Shared03.fact125, Shared01.fact427, Shared01.fact430, Shared01.fact431, Shared01.fact425, fact430, fact431, Shared03.fact188, fact432, Shared01.fact434, Shared01.fact410, Shared03.fact141, Shared01.fact418, Shared01.fact420, Shared01.fact417, Shared01.fact442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared03.fact136) (dec_true Shared03.fact185) (dec_true Shared03.fact170) (dec_false fact428) (dec_false fact429) (dec_false Shared03.fact190) (dec_false Shared03.fact216) (dec_false Shared03.fact220) (dec_false Shared03.fact226) (dec_false Shared01.fact435) (dec_false Shared03.fact189) (dec_false Shared03.fact215) (dec_true Shared01.fact421) (dec_true Shared01.fact414) (dec_true Shared03.fact135) (dec_true Shared03.fact125) (dec_true Shared01.fact427) (dec_true Shared01.fact430) (dec_false Shared01.fact431) (dec_false Shared01.fact425) (dec_false fact430) (dec_false fact431) (dec_false Shared03.fact188) (dec_false fact432) (dec_false Shared01.fact434) (dec_true Shared01.fact410) (dec_true Shared03.fact141) (dec_true Shared01.fact418) (dec_true Shared01.fact420) (dec_true Shared01.fact417) (dec_true Shared01.fact442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared03.fact127, Shared03.fact203⟩, realises165⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
