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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesKeller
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
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h6 : Nonempty (ℕ → ℝ) := inferInstance
  have _h7 : Nonempty unitInterval := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact2 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic116 _ _ _ Shared03.fact175 Shared03.fact158 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact3 : LocallyConnectedSpace (sp6) :=
  propLogic63 _ _ _ fact2 Shared02.fact175 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic14 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic59 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic59 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact186 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic59 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact188 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic59 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact14 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact190 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact15 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic64 _ _ Shared03.fact163 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic59 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic64 _ _ Shared03.fact163 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact19 : ¬(DiscreteTopology (sp6)) :=
  propLogic59 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic14 _ _ fact8 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic59 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact22 : ¬(ContractibleSpace (sp6)) :=
  propLogic14 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact24 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic119 _ _ Shared03.fact152 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact25 : ¬(CompactSpace (sp6)) :=
  propLogic59 _ _ _ fact24 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic74 _ _ Shared03.fact152 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact27 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic14 _ _ fact26 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
private theorem fact28 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic59 _ _ _ fact27 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact29 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic74 _ _ Shared03.fact152 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact30 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic59 _ _ _ fact29 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic60 _ _ _ Shared02.fact177 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic76 _ _ fact32 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic65 _ _ _ fact33 Shared02.fact171 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h72 : Nonempty (ℕ → ℝ) := inferInstance
  have _h73 : Nonempty unitInterval := inferInstance
  propLogic245 _ _ _ _ _ fact27 Shared02.fact173 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic14 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact37 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact182 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact38 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic124 _ _ _ _ _ _ _ _ _ _ fact37 Shared02.fact184 fact32 Shared02.fact173 Shared02.fact160 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact39 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic14 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact40 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic2 _ _ Shared03.fact167 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem fact41 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → ℝ)))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic8 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (ℕ → ℝ)))
private theorem fact43 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic68 _ _ _ fact42 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact44 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact183 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact45 : SecondCountableTopology (sp6) :=
  propLogic63 _ _ _ fact44 Shared02.fact183 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact46 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact47 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic59 _ _ _ fact46 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h98 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h91 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact45 fact47 h98
  exact h91
private theorem fact49 : RegularSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact179 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact50 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact176 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact51 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact52 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact53 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact54 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic26 _ _ _ _ fact44 fact52 fact53 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact55 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic27 _ _ _ _ fact44 fact49 fact54 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic14 _ _ fact55 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact57 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic59 _ _ _ fact56 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ fact55 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ fact54 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ fact53 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact61 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic123 _ _ Shared03.fact149 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact62 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic63 _ _ _ fact61 Shared02.fact154 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact63 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic63 _ _ _ fact37 Shared02.fact184 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact64 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact158 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact65 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact64 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact66 : PreconnectedSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact10 Shared00.fact10 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact67 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact68 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact67 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact69 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact178 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact70 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact69 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact71 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact9 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact72 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact73 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact72 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(LocallyConnectedSpace (sp0)) :=
  have h150 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h150
  have h151 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h151
  have h149 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h149
  have h153 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h153
  have h154 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h154
  have h152 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h152
  have _h148 : Nonempty (sp1) := inferInstance
  have _h155 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact24 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact75 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic64 _ _ Shared02.fact170 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact76 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h163 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic50 _ _ fact75 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact77 : ¬(DiscreteTopology (sp1)) :=
  have h166 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h166
  have h167 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h167
  have _h165 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ fact76 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact78 : ¬(Subsingleton (sp1)) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact79 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic49 _ _ _ fact78 Shared01.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact80 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact81 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h176 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h176
  have h177 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h177
  have h175 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h175
  have h179 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h179
  have h180 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h180
  have h178 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h178
  have _h174 : Nonempty (sp1) := inferInstance
  have _h181 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact41 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h186 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h186
  have h187 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h187
  have h185 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h185
  have h189 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h189
  have h190 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h190
  have h188 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h188
  have _h184 : Nonempty (sp1) := inferInstance
  have _h191 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact36 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact83 : ¬(TotallySeparatedSpace (sp0)) :=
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
  propLogic54 _ _ _ Shared01.fact42 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h206 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h206
  have h207 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h207
  have h205 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h205
  have h209 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h209
  have h210 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h210
  have h208 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h208
  have _h204 : Nonempty (sp1) := inferInstance
  have _h211 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact45 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h216 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h216
  have h217 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h217
  have h215 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h215
  have h219 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h219
  have h220 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h220
  have h218 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h218
  have _h214 : Nonempty (sp1) := inferInstance
  have _h221 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic54 _ _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(DiscreteTopology (sp0)) :=
  have _h224 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic50 _ _ fact77 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h229 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h229
  have h230 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h230
  have h228 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h228
  have h232 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h232
  have h233 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h233
  have h231 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h231
  have _h227 : Nonempty (sp1) := inferInstance
  have _h234 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact154 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact89 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact88 Shared03.fact110 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact90 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact91 : LocallyCompactSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact33 Shared00.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact92 : TopologyByExample.SoberSpace Circle :=
  propLogic2 _ _ Shared00.fact15 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
private theorem fact93 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic218 _ _ fact92 fact92 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact94 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Circle × Circle)))
private theorem fact95 : BaireSpace (sp1) :=
  have h253 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h253
  have h254 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h254
  have _h252 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h256 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h256
  have h257 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h257
  have _h255 : Nonempty (Circle × Circle) := inferInstance
  propLogic229 _ _ _ _ _ _ _ fact90 fact91 fact94 («conditional_rule.product-baire-transfers» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact96 : T1Space (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact169 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact97 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact96 Shared03.fact127 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact98 : T1Space (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact16 Shared00.fact16 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact99 : T1Space (sp1) :=
  propLogic1 _ _ _ fact97 fact98 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact100 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
private theorem fact101 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic9 _ _ _ fact101 fact75 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact103 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic59 _ _ _ fact102 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact104 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic48 _ _ _ fact103 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact105 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  have h277 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h277
  have h278 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h278
  have h276 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h276
  have h280 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h280
  have h281 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h281
  have h279 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h279
  have _h275 : Nonempty (sp1) := inferInstance
  have _h282 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ _ _ fact95 fact99 fact104 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact106 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact107 : ¬(ContractibleSpace (sp1)) :=
  propLogic54 _ _ _ fact106 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact108 : ¬(ContractibleSpace (sp0)) :=
  propLogic48 _ _ _ fact107 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic104 _ _ _ Shared03.fact124 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact110 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic51 _ _ _ fact109 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact111 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic51 _ _ _ fact110 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact112 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h297 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h298 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic60 _ _ _ Shared03.fact113 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact113 : ¬(CompactSpace (sp1)) :=
  have h301 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h301
  have h302 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h302
  have _h300 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h304 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h304
  have h305 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h305
  have _h303 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ fact112 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact114 : ¬(CompactSpace (sp0)) :=
  have h309 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h309
  have h310 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h310
  have h308 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h308
  have h312 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h312
  have h313 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h313
  have h311 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h311
  have _h307 : Nonempty (sp1) := inferInstance
  have _h314 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic48 _ _ _ fact113 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact115 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h319 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h320 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic104 _ _ _ Shared03.fact133 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact116 : ¬(LocallyCompactSpace (sp1)) :=
  have h323 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h323
  have h324 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h324
  have _h322 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h326 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h326
  have h327 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h327
  have _h325 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact115 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact117 : ¬(LocallyCompactSpace (sp0)) :=
  have h331 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h331
  have h332 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h332
  have h330 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h330
  have h334 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h334
  have h335 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h335
  have h333 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h333
  have _h329 : Nonempty (sp1) := inferInstance
  have _h336 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact116 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact118 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic62 _ _ Shared02.fact148 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact119 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact118 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact120 : SigmaCompactSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact13 Shared00.fact13 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact121 : SigmaCompactSpace (sp1) :=
  propLogic1 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact122 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact121 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact123 : T2Space (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact168 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact124 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact125 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact126 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic16 _ _ _ _ _ fact123 fact124 fact118 fact125 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact127 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic65 _ _ _ fact126 Shared03.fact136 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact128 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic201 _ _ Shared00.fact36 Shared00.fact36 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact129 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic55 _ _ _ fact127 fact128 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact130 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic55 _ _ _ fact129 Shared01.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact131 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic54 _ _ _ Shared01.fact28 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact132 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact123 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact133 : T2Space (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact15 Shared00.fact15 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact134 : T2Space (sp1) :=
  propLogic1 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact135 : T2Space (sp0) :=
  propLogic1 _ _ _ fact134 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact136 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic56 _ _ _ _ fact135 fact117 fact130 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact137 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ fact136 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact138 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact183 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact139 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact138 Shared03.fact142 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact140 : SecondCountableTopology (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact22 Shared00.fact22 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact141 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ fact139 fact140 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact142 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact141 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact143 : BaireSpace (sp0) :=
  have h390 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h390
  have h391 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h391
  have h389 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h389
  have h393 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h393
  have h394 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h394
  have h392 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h392
  have _h388 : Nonempty (sp1) := inferInstance
  have _h395 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic229 _ _ _ _ _ _ _ fact95 Shared01.fact33 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact144 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic128 _ _ _ _ _ _ fact122 fact142 fact135 fact143 fact117 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ fact137 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact146 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h403 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h403
  have h404 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h404
  have h402 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h402
  have h406 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h406
  have h407 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h407
  have h405 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h405
  have _h401 : Nonempty (sp1) := inferInstance
  have _h408 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact147 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h413 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h413
  have h414 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h414
  have h412 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h412
  have h416 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h416
  have h417 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h417
  have h415 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h415
  have _h411 : Nonempty (sp1) := inferInstance
  have _h418 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic212 _ _ _ _ _ Shared01.fact1 Shared01.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact187 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h425 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h426 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact148 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact150 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have h429 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h429
  have h430 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h430
  have _h428 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h432 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h432
  have h433 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h433
  have _h431 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ fact149 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact151 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h437 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h437
  have h438 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h438
  have h436 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h436
  have h440 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h440
  have h441 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h441
  have h439 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h439
  have _h435 : Nonempty (sp1) := inferInstance
  have _h442 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic49 _ _ _ fact150 Shared01.fact41 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact152 : RegularSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact151 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact153 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact150 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact154 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact155 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact156 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact157 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic26 _ _ _ _ fact138 fact155 fact156 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact158 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic27 _ _ _ _ fact138 fact152 fact157 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact159 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact158 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact160 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h461 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h462 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact159 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact161 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have h465 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h465
  have h466 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h466
  have _h464 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h468 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h468
  have h469 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h469
  have _h467 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact160 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact162 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h473 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h473
  have h474 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h474
  have h472 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h472
  have h476 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h476
  have h477 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h477
  have h475 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h475
  have _h471 : Nonempty (sp1) := inferInstance
  have _h478 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact161 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact163 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h483 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h484 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact158 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact164 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have h487 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h487
  have h488 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h488
  have _h486 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h490 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h490
  have h491 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h491
  have _h489 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact163 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact165 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h495 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h495
  have h496 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h496
  have h494 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h494
  have h498 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h498
  have h499 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h499
  have h497 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h497
  have _h493 : Nonempty (sp1) := inferInstance
  have _h500 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact164 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact166 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h505 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h506 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact157 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact167 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have h509 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h509
  have h510 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h510
  have _h508 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h512 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h512
  have h513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h513
  have _h511 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact166 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact168 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h517 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h517
  have h518 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h518
  have h516 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h516
  have h520 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h520
  have h521 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h521
  have h519 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h519
  have _h515 : Nonempty (sp1) := inferInstance
  have _h522 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact167 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact169 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h527 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h528 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact156 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact170 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have h531 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h531
  have h532 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h532
  have _h530 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h534 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h534
  have h535 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h535
  have _h533 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact169 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact171 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h539 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h539
  have h540 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h540
  have h538 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h538
  have h542 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h542
  have h543 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h543
  have h541 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h541
  have _h537 : Nonempty (sp1) := inferInstance
  have _h544 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact170 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact172 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact6 Shared00.fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact173 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ fact89 fact172 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact174 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact173 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact175 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic61 _ _ Shared02.fact184 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact176 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact175 Shared03.fact141 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact177 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact40 Shared00.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact178 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ fact176 fact177 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact179 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact178 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact180 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic194 _ _ _ Shared02.fact175 Shared02.fact158 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact181 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic21 _ _ _ fact180 Shared03.fact135 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact182 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact35 Shared00.fact35 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact183 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ _ fact181 fact182 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact184 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic7 _ _ fact76 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact185 : ¬(Subsingleton (Circle × Circle)) :=
  have h575 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h575
  have h576 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h576
  have _h574 : Nonempty (Circle × Circle) := inferInstance
  propLogic7 _ _ fact106 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact186 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic49 _ _ _ fact184 fact185 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact187 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic7 _ _ fact186 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact188 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact186 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact189 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h585 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h586 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact188 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact190 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have h589 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h589
  have h590 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h590
  have _h588 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h592 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h592
  have h593 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h593
  have _h591 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ fact189 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact191 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact188 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact192 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h599 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h600 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact191 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact193 : ¬(TotallySeparatedSpace (sp1)) :=
  have h603 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h603
  have h604 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h604
  have _h602 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h606 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h606
  have h607 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h607
  have _h605 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ fact192 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact194 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic73 _ _ Shared02.fact190 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact195 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h613 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h614 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact194 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h617 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h617
  have h618 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h618
  have _h616 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h620 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h620
  have h621 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h621
  have _h619 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ fact195 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic64 _ _ Shared02.fact170 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h627 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h628 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic59 _ _ _ fact197 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact199 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have h631 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h631
  have h632 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h632
  have _h630 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h634 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h634
  have h635 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h635
  have _h633 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ fact198 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact200 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic14 _ _ fact148 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h641 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h642 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact200 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact202 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have h645 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h645
  have h646 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h646
  have _h644 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h648 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h648
  have h649 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h649
  have _h647 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact201 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact203 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h653 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h654 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact41 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact204 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have h657 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h657
  have h658 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h658
  have _h656 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h660 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h660
  have h661 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h661
  have _h659 : Nonempty (Circle × Circle) := inferInstance
  propLogic52 _ _ _ _ _ _ _ _ _ _ _ _ _ fact90 fact97 fact103 fact203 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact205 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic56 _ _ _ _ fact134 fact116 fact129 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact206 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic14 _ _ fact205 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact207 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic128 _ _ _ _ _ _ fact121 fact141 fact134 fact95 fact116 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact208 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ fact206 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact209 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact210 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h673 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h674 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic68 _ _ _ fact209 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact211 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have h677 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h677
  have h678 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h678
  have _h676 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h680 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h680
  have h681 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h681
  have _h679 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact210 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact212 : CompactSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact3 Shared00.fact3 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact213 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h687 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h688 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic246 _ _ _ Shared00.fact3 Shared00.fact31 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact214 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have h691 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h691
  have h692 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h692
  have _h690 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h694 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h694
  have h695 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h695
  have _h693 : Nonempty (Circle × Circle) := inferInstance
  propLogic212 _ _ _ _ _ fact212 fact213 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact215 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h699 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h700 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact42 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact216 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have h703 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h703
  have h704 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h704
  have _h702 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h706 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h706
  have h707 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h707
  have _h705 : Nonempty (Circle × Circle) := inferInstance
  propLogic49 _ _ _ fact149 fact215 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact217 : ¬(PreconnectedSpace (sp3)) :=
  have h711 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h711
  have h712 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h712
  have _h710 : Nonempty (Circle × Circle) := inferInstance
  have _h713 : Nonempty (ℕ → Bool) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact218 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h717 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h717
  have h718 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h718
  have _h716 : Nonempty (Circle × Circle) := inferInstance
  have _h719 : Nonempty (ℕ → Bool) := inferInstance
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact219 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic71 _ _ _ Shared03.fact46 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact220 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic54 _ _ _ fact219 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact221 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic14 _ _ fact217 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact222 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact223 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic48 _ _ _ fact222 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact224 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact225 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic48 _ _ _ fact215 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact226 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic48 _ _ _ fact203 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact227 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h737 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h738 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact43 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact228 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic48 _ _ _ fact227 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact229 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h743 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h744 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact45 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ fact229 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact231 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact232 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic54 _ _ _ fact231 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact233 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic64 _ _ Shared03.fact45 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact234 : ¬(DiscreteTopology (sp3)) :=
  propLogic54 _ _ _ fact233 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact235 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h757 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h758 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic207 _ _ Shared00.fact37 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact236 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic48 _ _ _ fact235 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact237 : ¬(ContractibleSpace (sp3)) :=
  propLogic14 _ _ fact218 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact238 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact239 : CompactSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact41 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact240 : CompactSpace (sp3) :=
  propLogic72 _ _ _ fact212 fact239 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact241 : RegularSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact66 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact242 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact243 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact241 fact242 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact244 : LocallyCompactSpace (sp3) :=
  propLogic72 _ _ _ fact91 fact243 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact245 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact41 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact246 : SigmaCompactSpace (sp3) :=
  propLogic72 _ _ _ fact120 fact245 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact247 : T2Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact72 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact248 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact38 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact249 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact250 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact247 fact249 fact245 fact250 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact252 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic54 _ _ _ fact251 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact253 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic199 _ _ Shared00.fact30 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact254 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact59 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact255 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact254 fact233 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact256 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic55 _ _ _ fact253 fact255 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact257 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h801 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h801
  have h802 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h802
  have _h800 : Nonempty (Circle × Circle) := inferInstance
  have _h803 : Nonempty (ℕ → Bool) := inferInstance
  propLogic247 _ _ _ fact182 fact219 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact258 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic14 _ _ fact257 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact259 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact260 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact75 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact261 : SecondCountableTopology (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact68 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact262 : T1Space (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact73 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact263 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h815 : Nonempty (ℕ → Bool) := inferInstance
  propLogic95 _ _ _ _ _ _ fact239 fact260 fact261 fact262 fact255 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact264 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact259 fact263 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact265 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic14 _ _ fact258 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact266 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic79 _ _ _ _ _ fact260 fact248 fact261 fact233 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact267 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic53 _ _ _ fact266 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact268 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic109 _ _ _ _ _ fact212 fact239 fact213 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact269 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact270 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic48 _ _ _ fact269 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact271 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic48 _ _ _ fact271 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact273 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact274 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact275 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact276 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact277 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic72 _ _ _ fact273 fact276 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact23 Shared00.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact280 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic72 _ _ _ fact278 fact279 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact281 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic248 _ _ _ _ _ Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact22 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact282 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact283 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic12 _ _ _ _ fact140 fact282 fact278 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact284 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h851 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h850 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact284 h851
    exact h850
private theorem fact286 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic12 _ _ _ _ fact261 fact285 fact279 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact287 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic72 _ _ _ fact283 fact286 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact288 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic72 _ _ _ fact172 fact248 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact289 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic61 _ _ Shared03.fact69 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact290 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic72 _ _ _ fact177 fact289 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact291 : ¬(PreconnectedSpace (sp2)) :=
  have h863 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h863
  have h864 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h864
  have h862 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h862
  have _h861 : Nonempty (sp3) := inferInstance
  have h866 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h866
  have _h865 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h866
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact292 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h871 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h871
  have h872 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h872
  have h870 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h870
  have _h869 : Nonempty (sp3) := inferInstance
  have h874 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h874
  have _h873 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h874
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact293 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact220 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact294 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic14 _ _ fact291 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact295 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic48 _ _ _ fact223 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact296 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic7 _ _ fact295 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact297 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact225 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact298 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic48 _ _ _ fact226 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact299 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic48 _ _ _ fact228 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact300 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic48 _ _ _ fact230 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact301 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic48 _ _ _ fact232 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact302 : ¬(DiscreteTopology (sp2)) :=
  propLogic48 _ _ _ fact234 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact303 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic48 _ _ _ fact236 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact304 : ¬(ContractibleSpace (sp2)) :=
  propLogic14 _ _ fact292 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact305 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact306 : CompactSpace (sp2) :=
  propLogic72 _ _ _ fact240 Shared03.fact41 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact307 : LocallyCompactSpace (sp2) :=
  propLogic72 _ _ _ fact244 Shared03.fact61 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact308 : SigmaCompactSpace (sp2) :=
  propLogic72 _ _ _ fact246 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact309 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic54 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact310 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic80 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h915 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h915
  have h916 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h916
  have h914 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h914
  have _h913 : Nonempty (sp3) := inferInstance
  have h918 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h918
  have _h917 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h918
    exact (inferInstance))
  propLogic81 _ _ _ fact220 Shared03.fact62 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact312 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ fact311 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact313 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact264 Shared03.fact50 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact314 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ fact312 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact315 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic53 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact316 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic109 _ _ _ _ _ fact240 Shared03.fact41 fact268 («conditional_rule.sum-linearly-orderable-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact317 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic48 _ _ _ fact270 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
private theorem fact318 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic48 _ _ _ fact272 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact319 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic72 _ _ _ fact277 Shared03.fact54 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact320 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic72 _ _ _ fact280 Shared03.fact52 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact321 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic72 _ _ _ fact287 Shared03.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact322 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic72 _ _ _ fact288 Shared03.fact38 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact323 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic72 _ _ _ fact290 Shared03.fact69 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
private theorem fact324 : ¬(PreconnectedSpace (sp5)) :=
  have h946 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h946
  have h947 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h947
  have _h945 : Nonempty (Circle × Circle) := inferInstance
  have h949 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h949
  have _h948 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h949
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact325 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h953 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h953
  have h954 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h954
  have _h952 : Nonempty (Circle × Circle) := inferInstance
  have h956 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h956
  have _h955 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h956
    exact (inferInstance))
  propLogic58 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact326 : LocallyConnectedSpace (sp5) :=
  propLogic63 _ _ _ fact182 Shared03.fact62 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact327 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic14 _ _ fact324 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact328 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic59 _ _ _ fact222 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact329 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic7 _ _ fact328 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact330 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic59 _ _ _ fact215 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact331 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic59 _ _ _ fact203 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact332 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic59 _ _ _ fact227 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic59 _ _ _ fact229 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact334 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h976 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h977 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic199 _ _ Shared00.fact39 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact335 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic59 _ _ _ fact334 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact336 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h982 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic100 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact337 : ¬(DiscreteTopology (sp5)) :=
  propLogic59 _ _ _ fact336 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact338 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic59 _ _ _ fact235 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact339 : ¬(ContractibleSpace (sp5)) :=
  propLogic14 _ _ fact325 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact340 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic7 _ _ fact324 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact341 : CompactSpace (sp5) :=
  propLogic63 _ _ _ fact212 Shared03.fact41 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact342 : LocallyCompactSpace (sp5) :=
  propLogic63 _ _ _ fact91 Shared03.fact61 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact343 : SigmaCompactSpace (sp5) :=
  propLogic63 _ _ _ fact120 Shared03.fact70 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact344 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic60 _ _ _ Shared03.fact63 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact345 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic96 _ _ _ Shared03.fact58 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact346 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h1003 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1003
  have h1004 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1004
  have _h1002 : Nonempty (Circle × Circle) := inferInstance
  have h1006 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1006
  have _h1005 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1006
    exact (inferInstance))
  propLogic107 _ _ _ _ _ fact203 Shared03.fact64 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact347 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic14 _ _ fact346 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact348 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic21 _ _ _ fact259 Shared03.fact50 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact349 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic14 _ _ fact347 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact350 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic104 _ _ _ Shared03.fact67 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact351 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic110 _ _ _ _ _ fact212 Shared03.fact41 fact213 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact352 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic59 _ _ _ fact269 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact353 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic59 _ _ _ fact271 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact354 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ fact273 Shared03.fact54 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact355 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic63 _ _ _ fact278 Shared03.fact52 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact356 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic63 _ _ _ fact283 Shared03.fact77 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact357 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic63 _ _ _ fact172 Shared03.fact38 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact358 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic63 _ _ _ fact177 Shared03.fact69 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact359 : ¬(PreconnectedSpace (sp4)) :=
  have h1034 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1034
  have _h1033 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1034
    exact (inferInstance))
  have h1036 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1036
  have h1037 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1037
  have _h1035 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ Shared03.fact46 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact360 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h1041 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1041
  have _h1040 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1041
    exact (inferInstance))
  have h1043 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1043
  have h1044 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1044
  have _h1042 : Nonempty (Circle × Circle) := inferInstance
  propLogic48 _ _ _ Shared03.fact47 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact361 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact62 fact182 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact362 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic49 _ _ _ Shared03.fact45 fact185 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact363 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic7 _ _ fact362 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact364 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h1054 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1054
  have _h1053 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1054
    exact (inferInstance))
  have h1056 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1056
  have h1057 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1057
  have _h1055 : Nonempty (Circle × Circle) := inferInstance
  propLogic54 _ _ _ fact215 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact365 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h1061 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1061
  have _h1060 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1061
    exact (inferInstance))
  have h1063 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1063
  have h1064 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1064
  have _h1062 : Nonempty (Circle × Circle) := inferInstance
  propLogic54 _ _ _ fact203 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact366 : ¬(TotallySeparatedSpace (sp4)) :=
  have h1068 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1068
  have _h1067 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1068
    exact (inferInstance))
  have h1070 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1070
  have h1071 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1071
  have _h1069 : Nonempty (Circle × Circle) := inferInstance
  propLogic54 _ _ _ fact227 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact367 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h1075 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1075
  have _h1074 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1075
    exact (inferInstance))
  have h1077 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1077
  have h1078 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1078
  have _h1076 : Nonempty (Circle × Circle) := inferInstance
  propLogic54 _ _ _ fact229 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact368 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h1082 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1082
  have _h1081 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1082
    exact (inferInstance))
  have h1084 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1084
  have h1085 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1085
  have _h1083 : Nonempty (Circle × Circle) := inferInstance
  propLogic54 _ _ _ fact334 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact369 : ¬(DiscreteTopology (sp4)) :=
  have h1089 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1089
  have _h1088 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1089
    exact (inferInstance))
  propLogic50 _ _ fact336 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact370 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h1093 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1093
  have _h1092 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1093
    exact (inferInstance))
  have h1095 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1095
  have h1096 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1096
  have _h1094 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact235 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact371 : SigmaCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact70 fact120 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact372 : RegularSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact14 Shared00.fact14 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact373 : RegularSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact66 fact372 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact374 : T1Space (sp4) :=
  propLogic1 _ _ _ Shared03.fact73 fact98 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact375 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h1109 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1109
  have _h1108 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1109
    exact (inferInstance))
  have h1111 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1111
  have h1112 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1112
  have _h1110 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact271 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact376 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic32 _ _ _ _ _ fact371 fact373 fact374 fact375 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact377 : ¬(ContractibleSpace (sp4)) :=
  propLogic48 _ _ _ Shared03.fact48 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact378 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic51 _ _ _ Shared03.fact55 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact379 : CompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact41 fact212 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact380 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact61 fact91 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact381 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic55 _ _ _ Shared03.fact63 fact128 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact382 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic54 _ _ _ fact253 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact383 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic218 _ _ Shared00.fact29 Shared00.fact29 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact384 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact59 fact383 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact385 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact386 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact387 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact40 fact386 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact388 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic227 _ _ _ _ _ Shared03.fact37 fact259 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact389 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic1 _ _ _ Shared03.fact34 fact385 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact390 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h1141 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1141
  have _h1140 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1141
    exact (inferInstance))
  have h1143 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1143
  have h1144 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1144
  have _h1142 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ Shared03.fact67 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact391 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h1148 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1148
  have _h1147 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1148
    exact (inferInstance))
  have h1150 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1150
  have h1151 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1151
  have _h1149 : Nonempty (Circle × Circle) := inferInstance
  propLogic212 _ _ _ _ _ fact212 fact213 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact392 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h1155 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1155
  have _h1154 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1155
    exact (inferInstance))
  have h1157 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1157
  have h1158 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1158
  have _h1156 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact269 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact393 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic228 _ _ _ _ _ _ _ _ Shared03.fact37 fact273 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact394 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact52 fact278 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact395 : SecondCountableTopology (sp4) :=
  propLogic1 _ _ _ Shared03.fact68 fact140 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact396 : CompletelyNormalSpace (sp4) :=
  have h1169 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1169
  have _h1168 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1169
    exact (inferInstance))
  propLogic70 _ _ _ Shared03.fact37 fact282 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact397 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic12 _ _ _ _ fact395 fact396 fact394 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact398 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact38 fact172 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact399 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact69 fact177 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact400 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic222 _ _ Shared00.fact27 Shared00.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact401 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic7 _ _ fact222 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact402 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic207 _ _ Shared00.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact403 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h1183 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1184 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic207 _ _ Shared00.fact38 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact404 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact405 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact406 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact407 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact408 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact409 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact410 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact411 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic19 _ _ _ fact409 fact410 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact412 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact411 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact413 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact410 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact414 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact413 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact415 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact405 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact416 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic17 _ _ _ fact404 fact415 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact417 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ _ fact408 fact416 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact418 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact419 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact418 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact420 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact410 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact421 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact422 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact405 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact423 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact424 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact425 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact418 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact426 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact427 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact428 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic16 _ _ _ _ _ fact409 fact427 fact426 fact423 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact429 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact430 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact419 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact431 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic15 _ _ _ _ fact404 fact429 fact430 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact432 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact433 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact432 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact434 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact426 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact435 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic31 _ _ _ fact408 fact434 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact436 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ _ fact408 fact435 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact437 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic25 _ _ _ _ _ fact404 fact436 fact427 fact432 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact438 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic14 _ _ fact433 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact439 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h1237 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h1236 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact404 fact406 h1237
  exact h1236
private theorem fact441 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact442 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact443 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic3 _ _ _ _ _ fact426 fact442 fact429 fact421 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact444 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact445 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic5 _ _ _ _ fact444 fact436 fact442 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact446 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact447 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact448 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic12 _ _ _ _ fact436 fact447 fact445 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact449 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact450 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact451 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact452 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact451 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact453 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact454 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
private theorem fact455 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1258 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact456 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ _ fact451 fact455 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact457 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact456 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact458 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic20 _ _ _ fact452 fact455 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact459 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact453 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact460 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic17 _ _ _ fact450 fact459 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact461 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact460 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact462 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact453 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact463 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact462 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact464 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic17 _ _ _ fact450 fact463 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact465 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ _ fact451 fact455 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact466 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact458 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact467 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact468 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact469 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact470 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact471 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact472 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact473 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ _ fact471 fact472 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact474 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact475 : T2Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact476 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact469 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact477 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  propLogic16 _ _ _ _ _ fact475 fact476 fact474 fact449 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.WarsawCircle)))
private theorem fact478 : T1Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact475 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact479 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic15 _ _ _ _ fact450 fact478 fact455 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact480 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact481 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact480 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact482 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact474 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact483 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic31 _ _ _ fact470 fact482 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact484 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic33 _ _ _ _ _ _ fact469 fact483 fact450 fact473 fact453 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact485 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic14 _ _ fact481 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact486 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h1312 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * - 
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h1311 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact450 fact453 h1312
  exact h1311
private theorem fact488 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact489 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ _ _ fact474 fact471 fact478 fact467 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact490 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact489 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact491 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact492 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact493 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic4 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact494 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ _ fact490 fact493 fact471 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact495 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact496 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact495 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact497 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic12 _ _ _ _ fact493 fact496 fact494 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact498 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact499 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact498 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact500 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact501 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact500 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact502 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact501 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact503 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact498 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact504 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact503 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact505 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact506 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact505 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact507 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact508 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact509 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact508 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact510 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact509 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact511 : T0Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact510 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact512 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic20 _ _ _ fact511 fact507 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact513 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact514 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact513 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact515 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic10 _ _ _ fact500 fact514 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact516 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact505 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact517 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact518 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact517 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact519 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact499 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact520 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact498 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact521 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact522 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact508 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact523 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact524 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact523 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact525 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact522 fact524 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact526 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact523 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact527 : BaireSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact522 fact524 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact528 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact529 : ¬(Subsingleton TopologyByExample.ClosedRealRaySums.Space) :=
  have _h1377 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  propLogic7 _ _ fact528 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact530 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic29 _ _ _ _ _ fact509 fact527 fact526 fact529 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact531 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact532 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact531 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact533 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic14 _ _ fact532 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact534 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact535 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact536 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact517 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact537 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact536 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact538 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact517 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact539 : LindelofSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact526 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact540 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic31 _ _ _ fact508 fact539 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact541 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ _ fact508 fact540 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h1398 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h1397 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact535 h1398
    exact h1397
private theorem fact543 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic12 _ _ _ _ fact541 fact542 fact538 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact544 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact508 fact524 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact545 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic37 _ _ _ Shared02.fact172 Shared02.fact164 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact546 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic7 _ _ fact545 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact547 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact548 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic14 _ _ fact547 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact549 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic14 _ _ fact548 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact25, fact28, fact30, fact31, fact34, fact35, fact36, fact38, fact39, fact43, fact48, fact47, fact57, fact58, fact59, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact0) (dec_false fact1) (dec_true fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact43) (dec_false fact48) (dec_false fact47) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact62, fact63⟩, realises3⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact68, fact73, fact74, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact105, fact108, fact111, fact114, fact117, fact122, fact130, fact131, fact136, fact137, fact144, fact145, fact146, fact147, fact151, fact162, fact165, fact168, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact68) (dec_true fact73) (dec_false fact74) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact105) (dec_false fact108) (dec_false fact111) (dec_false fact114) (dec_false fact117) (dec_true fact122) (dec_false fact130) (dec_false fact131) (dec_false fact136) (dec_false fact137) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact151) (dec_false fact162) (dec_false fact165) (dec_false fact168) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact174, fact179⟩, realises11⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact67, fact72, fact183, fact186, fact187, fact150, fact190, fact193, fact196, fact199, fact77, fact202, fact204, fact107, fact110, fact113, fact116, fact121, fact129, fact104, fact205, fact206, fact207, fact208, fact211, fact214, fact216, fact161, fact164, fact167, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact67) (dec_true fact72) (dec_true fact183) (dec_false fact186) (dec_false fact187) (dec_false fact150) (dec_false fact190) (dec_false fact193) (dec_false fact196) (dec_false fact199) (dec_false fact77) (dec_false fact202) (dec_false fact204) (dec_false fact107) (dec_false fact110) (dec_false fact113) (dec_false fact116) (dec_true fact121) (dec_false fact129) (dec_false fact104) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact211) (dec_false fact214) (dec_false fact216) (dec_false fact161) (dec_false fact164) (dec_false fact167) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact173, fact178⟩, realises13⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact217, fact218, fact220, fact221, fact224, fact225, fact226, fact228, fact230, fact232, fact234, fact236, fact223, fact237, fact238, fact240, fact244, fact246, fact252, fact256, fact257, fact258, fact264, fact265, fact267, fact268, fact270, fact272, fact277, fact280, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact221) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact223) (dec_false fact237) (dec_false fact238) (dec_true fact240) (dec_true fact244) (dec_true fact246) (dec_false fact252) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact264) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact270) (dec_false fact272) (dec_true fact277) (dec_true fact280) (dec_true fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact288, fact290⟩, realises88⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact291, fact292, fact293, fact294, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact295, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact295) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact322, fact323⟩, realises92⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact324, fact325, fact326, fact327, fact329, fact330, fact331, fact332, fact333, fact335, fact337, fact338, fact328, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact335) (dec_false fact337) (dec_false fact338) (dec_false fact328) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact357, fact358⟩, realises93⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact376, fact377, fact378, fact379, fact380, fact371, fact381, fact382, fact384, fact387, fact388, fact389, fact390, fact391, fact392, fact375, fact393, fact394, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_true fact380) (dec_true fact371) (dec_false fact381) (dec_false fact382) (dec_true fact384) (dec_true fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact375) (dec_true fact393) (dec_true fact394) (dec_true fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact398, fact399⟩, realises98⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact66, fact71, fact182, fact400, fact401, fact215, fact203, fact227, fact229, fact334, fact336, fact235, fact222, fact106, fact402, fact212, fact91, fact120, fact128, fact253, fact383, fact386, fact259, fact385, fact403, fact213, fact269, fact271, fact273, fact278, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact66) (dec_true fact71) (dec_true fact182) (dec_false fact400) (dec_false fact401) (dec_false fact215) (dec_false fact203) (dec_false fact227) (dec_false fact229) (dec_false fact334) (dec_false fact336) (dec_false fact235) (dec_false fact222) (dec_false fact106) (dec_false fact402) (dec_true fact212) (dec_true fact91) (dec_true fact120) (dec_false fact128) (dec_false fact253) (dec_true fact383) (dec_true fact386) (dec_true fact259) (dec_true fact385) (dec_false fact403) (dec_false fact213) (dec_false fact269) (dec_false fact271) (dec_true fact273) (dec_true fact278) (dec_true fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact172, fact177⟩, realises99⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact404, fact405, fact406, fact411, fact412, fact410, fact413, fact414, fact416, fact417, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact428, fact431, fact432, fact433, fact437, fact438, fact439, fact440, fact441, fact443, fact444, fact445, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact411) (dec_false fact412) (dec_false fact410) (dec_false fact413) (dec_false fact414) (dec_false fact416) (dec_false fact417) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact428) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact443) (dec_true fact444) (dec_true fact445) (dec_true fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact407, fact435⟩, realises110⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact450, fact452, fact453, fact456, fact457, fact458, fact460, fact461, fact464, fact465, fact459, fact466, fact467, fact454, fact449, fact468, fact473, fact474, fact477, fact479, fact480, fact481, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact494, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact450) (dec_true fact452) (dec_false fact453) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact460) (dec_false fact461) (dec_false fact464) (dec_false fact465) (dec_false fact459) (dec_false fact466) (dec_true fact467) (dec_false fact454) (dec_true fact449) (dec_true fact468) (dec_true fact473) (dec_true fact474) (dec_false fact477) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_true fact490) (dec_true fact494) (dec_true fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact469, fact483⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact498, fact499, fact502, fact503, fact504, fact505, fact506, fact507, fact512, fact515, fact514, fact516, fact518, fact519, fact520, fact521, fact525, fact526, fact530, fact528, fact531, fact532, fact513, fact533, fact534, fact535, fact517, fact536, fact537, fact538, fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact498) (dec_false fact499) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact512) (dec_false fact515) (dec_false fact514) (dec_false fact516) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact525) (dec_true fact526) (dec_false fact530) (dec_false fact528) (dec_false fact531) (dec_false fact532) (dec_false fact513) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_true fact517) (dec_true fact536) (dec_true fact537) (dec_true fact538) (dec_true fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact544, fact540⟩, realises161⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared02.fact158, Shared02.fact178, Shared02.fact175, fact545, fact546, Shared02.fact187, Shared02.fact186, Shared02.fact188, Shared02.fact190, Shared02.fact181, Shared02.fact164, Shared02.fact179, Shared02.fact167, Shared02.fact159, Shared02.fact157, Shared02.fact148, Shared02.fact173, Shared02.fact176, Shared02.fact177, Shared02.fact171, fact547, fact548, Shared02.fact160, fact549, Shared02.fact180, Shared02.fact155, Shared02.fact161, Shared02.fact163, Shared02.fact166, Shared02.fact162, Shared02.fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared02.fact158) (dec_true Shared02.fact178) (dec_true Shared02.fact175) (dec_false fact545) (dec_false fact546) (dec_false Shared02.fact187) (dec_false Shared02.fact186) (dec_false Shared02.fact188) (dec_false Shared02.fact190) (dec_false Shared02.fact181) (dec_false Shared02.fact164) (dec_false Shared02.fact179) (dec_true Shared02.fact167) (dec_true Shared02.fact159) (dec_true Shared02.fact157) (dec_true Shared02.fact148) (dec_true Shared02.fact173) (dec_true Shared02.fact176) (dec_false Shared02.fact177) (dec_false Shared02.fact171) (dec_false fact547) (dec_false fact548) (dec_false Shared02.fact160) (dec_false fact549) (dec_false Shared02.fact180) (dec_true Shared02.fact155) (dec_true Shared02.fact161) (dec_true Shared02.fact163) (dec_true Shared02.fact166) (dec_true Shared02.fact162) (dec_true Shared02.fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared02.fact154, Shared02.fact184⟩, realises165⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
