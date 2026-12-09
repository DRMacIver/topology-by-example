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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h6 : Nonempty (ℕ → ℝ) := inferInstance
  have _h7 : Nonempty unitInterval := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact2 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic119 _ _ _ Shared03.fact176 Shared03.fact159 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
private theorem fact3 : LocallyConnectedSpace (sp6) :=
  propLogic65 _ _ _ fact2 Shared01.fact177 («conditional_rule.sum-locally-connected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact5 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic61 _ _ _ fact5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact7 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic122 _ _ Shared03.fact188 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact8 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic122 _ _ Shared03.fact187 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
private theorem fact11 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic61 _ _ _ fact10 («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact12 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic122 _ _ Shared03.fact189 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
private theorem fact13 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic61 _ _ _ fact12 («conditional_rule.sum-totally-separated» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact14 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic122 _ _ Shared03.fact191 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
private theorem fact15 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact14 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact16 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic66 _ _ Shared03.fact164 («conditional_rule.countable-power-scattered» (X := (ℝ)))
private theorem fact17 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic61 _ _ _ fact16 («conditional_rule.sum-scattered» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact18 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic66 _ _ Shared03.fact164 («conditional_rule.countable-power-discrete» (X := (ℝ)))
private theorem fact19 : ¬(DiscreteTopology (sp6)) :=
  propLogic61 _ _ _ fact18 («conditional_rule.sum-discrete» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact20 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
private theorem fact21 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic61 _ _ _ fact20 («conditional_rule.sum-punctiform» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact22 : ¬(ContractibleSpace (sp6)) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact24 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic122 _ _ Shared03.fact153 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact25 : ¬(CompactSpace (sp6)) :=
  propLogic61 _ _ _ fact24 («conditional_rule.sum-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (ℕ → ℝ)) :=
  propLogic76 _ _ Shared03.fact153 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℝ)))
private theorem fact27 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact26 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℝ)))
private theorem fact28 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact27 («conditional_rule.sum-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact29 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic76 _ _ Shared03.fact153 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
private theorem fact30 : ¬(SigmaCompactSpace (sp6)) :=
  propLogic61 _ _ _ fact29 («conditional_rule.sum-sigma-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact179 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact32 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic78 _ _ fact32 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic67 _ _ _ fact33 Shared01.fact173 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h72 : Nonempty (ℕ → ℝ) := inferInstance
  have _h73 : Nonempty unitInterval := inferInstance
  propLogic251 _ _ _ _ _ fact27 Shared01.fact175 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact37 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic126 _ _ Shared03.fact183 («conditional_rule.countable-power-separable» (X := (ℝ)))
private theorem fact38 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic127 _ _ _ _ _ _ _ _ _ _ fact37 Shared01.fact186 fact32 Shared01.fact175 Shared01.fact163 («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact39 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic7 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact40 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
private theorem fact41 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic8 _ _ fact40 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic70 _ _ _ fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact43 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic126 _ _ Shared03.fact184 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem fact44 : SecondCountableTopology (sp6) :=
  propLogic65 _ _ _ fact43 Shared01.fact185 («conditional_rule.sum-second-countable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact45 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
private theorem fact46 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic61 _ _ _ fact45 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℝ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h94 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h87 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact44 fact46 h94
  exact h87
private theorem fact48 : RegularSpace (ℕ → ℝ) :=
  propLogic126 _ _ Shared03.fact180 («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem fact49 : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogic126 _ _ Shared03.fact177 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem fact50 : PerfectlyNormalSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → ℝ)))
private theorem fact51 : CompletelyNormalSpace (ℕ → ℝ) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → ℝ)))
private theorem fact52 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
private theorem fact53 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic24 _ _ _ _ fact43 fact51 fact52 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → ℝ)))
private theorem fact54 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic18 _ _ _ _ fact43 fact48 fact53 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → ℝ)))
private theorem fact55 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
private theorem fact56 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic61 _ _ _ fact55 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact54 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact53 («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ fact52 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact60 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic126 _ _ Shared03.fact150 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem fact61 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic65 _ _ _ fact60 Shared01.fact157 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact62 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic65 _ _ _ fact37 Shared01.fact186 («conditional_rule.sum-separable» (X := (ℕ → ℝ)) (Y := (unitInterval)))
private theorem fact63 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact161 («conditional_rule.countable-power-connected» (X := (unitInterval)))
private theorem fact64 : PreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact63 Shared03.fact119 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact65 : PreconnectedSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact10 Shared00.fact10 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact66 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact67 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact66 Shared01.fact11 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact68 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact180 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
private theorem fact69 : TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact68 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact70 : TopologyByExample.PathPreconnectedSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact9 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact71 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic1 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact72 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic1 _ _ _ fact71 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact73 : ¬(LocallyConnectedSpace (sp0)) :=
  have h146 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h146
  have h147 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h147
  have h145 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h145
  have h149 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h149
  have h150 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h150
  have h148 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h148
  have _h144 : Nonempty (sp1) := inferInstance
  have _h151 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact24 («conditional_rule.product-locally-connected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact74 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic66 _ _ Shared01.fact172 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
private theorem fact75 : ¬(DiscreteTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h159 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic52 _ _ fact74 («conditional_rule.product-discrete-first-factor» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact76 : ¬(DiscreteTopology (sp1)) :=
  have h162 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h162
  have h163 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h163
  have _h161 : Nonempty (Circle × Circle) := inferInstance
  propLogic52 _ _ fact75 («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact77 : ¬(Subsingleton (sp1)) :=
  propLogic8 _ _ fact76 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp1)))
private theorem fact78 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic51 _ _ _ fact77 Shared01.fact27 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact79 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic8 _ _ fact78 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp0)))
private theorem fact80 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  have h172 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h172
  have h173 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h173
  have h171 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h171
  have h175 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h175
  have h176 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h176
  have h174 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h174
  have _h170 : Nonempty (sp1) := inferInstance
  have _h177 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact41 («conditional_rule.product-totally-path-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact81 : ¬(TotallyDisconnectedSpace (sp0)) :=
  have h182 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h182
  have h183 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h183
  have h181 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h181
  have h185 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h185
  have h186 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h186
  have h184 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h184
  have _h180 : Nonempty (sp1) := inferInstance
  have _h187 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact36 («conditional_rule.product-totally-disconnected» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact82 : ¬(TotallySeparatedSpace (sp0)) :=
  have h192 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h192
  have h193 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h193
  have h191 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h191
  have h195 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h195
  have h196 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h196
  have h194 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h194
  have _h190 : Nonempty (sp1) := inferInstance
  have _h197 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact42 («conditional_rule.product-totally-separated» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact83 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h202 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h202
  have h203 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h203
  have h201 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h201
  have h205 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h205
  have h206 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h206
  have h204 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h204
  have _h200 : Nonempty (sp1) := inferInstance
  have _h207 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact45 («conditional_rule.product-zero-dimensional» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact84 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h212 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h212
  have h213 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h213
  have h211 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h211
  have h215 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h215
  have h216 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h216
  have h214 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h214
  have _h210 : Nonempty (sp1) := inferInstance
  have _h217 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic56 _ _ _ Shared01.fact39 («conditional_rule.product-scattered» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact85 : ¬(DiscreteTopology (sp0)) :=
  have _h220 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic52 _ _ fact76 («conditional_rule.product-discrete-first-factor» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact86 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  have h225 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h225
  have h226 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h226
  have h224 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h224
  have h228 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h228
  have h229 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h229
  have h227 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h227
  have _h223 : Nonempty (sp1) := inferInstance
  have _h230 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact37 («conditional_rule.product-punctiform-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact87 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact157 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
private theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact87 Shared03.fact111 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact89 : BaireSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact90 : LocallyCompactSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact35 Shared00.fact35 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact91 : TopologyByExample.SoberSpace Circle :=
  propLogic2 _ _ Shared00.fact15 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
private theorem fact92 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic221 _ _ fact91 fact91 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact93 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Circle × Circle)))
private theorem fact94 : BaireSpace (sp1) :=
  have h249 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h249
  have h250 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h250
  have _h248 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h252 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h252
  have h253 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h253
  have _h251 : Nonempty (Circle × Circle) := inferInstance
  propLogic235 _ _ _ _ _ _ _ fact89 fact90 fact93 («conditional_rule.product-baire-transfers» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact95 : T1Space (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact171 («conditional_rule.countable-power-t1» (X := (unitInterval)))
private theorem fact96 : T1Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact95 Shared03.fact128 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact97 : T1Space (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact16 Shared00.fact16 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact98 : T1Space (sp1) :=
  propLogic1 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact99 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
private theorem fact100 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
private theorem fact101 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic10 _ _ _ fact100 fact74 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
private theorem fact102 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic61 _ _ _ fact101 («conditional_rule.product-has-isolated-point» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact103 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic50 _ _ _ fact102 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact104 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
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
  propLogic54 _ _ _ _ _ _ _ _ _ _ _ _ _ fact94 fact98 fact103 Shared01.fact36 («conditional_rule.product-cds-polish-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact105 : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact106 : ¬(ContractibleSpace (sp1)) :=
  propLogic56 _ _ _ fact105 («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact107 : ¬(ContractibleSpace (sp0)) :=
  propLogic50 _ _ _ fact106 («conditional_rule.product-contractible» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact108 : ¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic107 _ _ _ Shared03.fact125 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic53 _ _ _ fact108 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact110 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic53 _ _ _ fact109 («conditional_rule.product-not-fixed-point-property-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact111 : ¬(CompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h293 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h294 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic62 _ _ _ Shared03.fact114 («conditional_rule.product-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact112 : ¬(CompactSpace (sp1)) :=
  have h297 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h297
  have h298 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h298
  have _h296 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h300 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h300
  have h301 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h301
  have _h299 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ fact111 («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact113 : ¬(CompactSpace (sp0)) :=
  have h305 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h305
  have h306 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h306
  have h304 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h304
  have h308 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h308
  have h309 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h309
  have h307 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h307
  have _h303 : Nonempty (sp1) := inferInstance
  have _h310 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic50 _ _ _ fact112 («conditional_rule.product-compact» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact114 : ¬(LocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h315 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h316 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic107 _ _ _ Shared03.fact134 («conditional_rule.product-locally-compact-factors» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact115 : ¬(LocallyCompactSpace (sp1)) :=
  have h319 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h319
  have h320 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h320
  have _h318 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h322 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h322
  have h323 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h323
  have _h321 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact114 («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact116 : ¬(LocallyCompactSpace (sp0)) :=
  have h327 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h327
  have h328 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h328
  have h326 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h326
  have h330 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h330
  have h331 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h331
  have h329 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h329
  have _h325 : Nonempty (sp1) := inferInstance
  have _h332 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ fact115 («conditional_rule.product-locally-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact117 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic64 _ _ Shared01.fact151 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
private theorem fact118 : SigmaCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact117 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact119 : SigmaCompactSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact13 Shared00.fact13 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact120 : SigmaCompactSpace (sp1) :=
  propLogic1 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact121 : SigmaCompactSpace (sp0) :=
  propLogic1 _ _ _ fact120 Shared01.fact17 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact122 : T2Space (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact170 («conditional_rule.countable-power-t2» (X := (unitInterval)))
private theorem fact123 : BaireSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → unitInterval)))
private theorem fact124 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
private theorem fact125 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  propLogic21 _ _ _ _ _ fact122 fact123 fact117 fact124 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (ℕ → unitInterval)))
private theorem fact126 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic67 _ _ _ fact125 Shared03.fact137 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact127 : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle)) :=
  propLogic204 _ _ Shared00.fact38 Shared00.fact38 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact128 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic57 _ _ _ fact126 fact127 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact129 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic57 _ _ _ fact128 Shared01.fact34 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact130 : ¬(TopologyByExample.HasIsolatedPoint (sp0)) :=
  propLogic56 _ _ _ Shared01.fact28 («conditional_rule.product-has-isolated-point» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact131 : T2Space ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact122 Shared03.fact127 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact132 : T2Space (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact15 Shared00.fact15 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact133 : T2Space (sp1) :=
  propLogic1 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact134 : T2Space (sp0) :=
  propLogic1 _ _ _ fact133 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact135 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic58 _ _ _ _ fact134 fact116 fact129 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp0)) (h3 := h3))
private theorem fact136 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact135 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact137 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact185 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
private theorem fact138 : SecondCountableTopology ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact137 Shared03.fact143 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact139 : SecondCountableTopology (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact22 Shared00.fact22 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact140 : SecondCountableTopology (sp1) :=
  propLogic1 _ _ _ fact138 fact139 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact141 : SecondCountableTopology (sp0) :=
  propLogic1 _ _ _ fact140 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact142 : BaireSpace (sp0) :=
  have h386 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h386
  have h387 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h387
  have h385 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h385
  have h389 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h389
  have h390 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h390
  have h388 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h388
  have _h384 : Nonempty (sp1) := inferInstance
  have _h391 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic235 _ _ _ _ _ _ _ fact94 Shared01.fact33 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact143 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic131 _ _ _ _ _ _ fact121 fact141 fact134 fact142 fact116 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp0)))
private theorem fact144 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact136 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact145 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  have h399 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h399
  have h400 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h400
  have h398 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h398
  have h402 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h402
  have h403 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h403
  have h401 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h401
  have _h397 : Nonempty (sp1) := inferInstance
  have _h404 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact38 («conditional_rule.product-rigid-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact146 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have h409 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h409
  have h410 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h410
  have h408 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h408
  have h412 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h412
  have h413 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h413
  have h411 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h411
  have _h407 : Nonempty (sp1) := inferInstance
  have _h414 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic215 _ _ _ _ _ Shared01.fact1 Shared01.fact32 («conditional_rule.product-linearly-orderable-compact-factors» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact147 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact189 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
private theorem fact148 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h421 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h422 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic61 _ _ _ fact147 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  have h425 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h425
  have h426 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h426
  have _h424 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h428 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h428
  have h429 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h429
  have _h427 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ fact148 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact150 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  have h433 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h433
  have h434 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h434
  have h432 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h432
  have h436 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h436
  have h437 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h437
  have h435 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h435
  have _h431 : Nonempty (sp1) := inferInstance
  have _h438 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic51 _ _ _ fact149 Shared01.fact41 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact151 : RegularSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact154 («conditional_rule.countable-power-regular» (X := (unitInterval)))
private theorem fact152 : TopologicalSpace.MetrizableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact153 («conditional_rule.countable-power-metrizable» (X := (unitInterval)))
private theorem fact153 : PerfectlyNormalSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → unitInterval)))
private theorem fact154 : CompletelyNormalSpace (ℕ → unitInterval) :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → unitInterval)))
private theorem fact155 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
private theorem fact156 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ _ _ fact137 fact154 fact155 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact157 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic18 _ _ _ _ fact137 fact151 fact156 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → unitInterval)))
private theorem fact158 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
private theorem fact159 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h457 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h458 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic70 _ _ _ fact158 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact160 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  have h461 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h461
  have h462 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h462
  have _h460 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h464 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h464
  have h465 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h465
  have _h463 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact159 («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact161 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  have h469 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h469
  have h470 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h470
  have h468 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h468
  have h472 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h472
  have h473 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h473
  have h471 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h471
  have _h467 : Nonempty (sp1) := inferInstance
  have _h474 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ fact160 («conditional_rule.product-dim-at-most-one-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact162 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h479 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h480 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic70 _ _ _ fact157 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact163 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  have h483 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h483
  have h484 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h484
  have _h482 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h486 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h486
  have h487 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h487
  have _h485 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact162 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact164 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  have h491 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h491
  have h492 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h492
  have h490 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h490
  have h494 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h494
  have h495 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h495
  have h493 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h493
  have _h489 : Nonempty (sp1) := inferInstance
  have _h496 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ fact163 («conditional_rule.product-finite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact165 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h501 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h502 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic70 _ _ _ fact156 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact166 : ¬(TopologyByExample.CountableDimensionalSpace (sp1)) :=
  have h505 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h505
  have h506 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h506
  have _h504 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h508 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h508
  have h509 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h509
  have _h507 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact165 («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact167 : ¬(TopologyByExample.CountableDimensionalSpace (sp0)) :=
  have h513 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h513
  have h514 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h514
  have h512 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h512
  have h516 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h516
  have h517 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h517
  have h515 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h515
  have _h511 : Nonempty (sp1) := inferInstance
  have _h518 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ fact166 («conditional_rule.product-countable-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact168 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h523 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h524 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic70 _ _ _ fact155 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact169 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1)) :=
  have h527 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h527
  have h528 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h528
  have _h526 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h530 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h530
  have h531 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h531
  have _h529 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact168 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact170 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0)) :=
  have h535 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h535
  have h536 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h536
  have h534 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h534
  have h538 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h538
  have h539 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h539
  have h537 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h537
  have _h533 : Nonempty (sp1) := inferInstance
  have _h540 : Nonempty TopologyByExample.CombSpace := inferInstance
  propLogic53 _ _ _ fact169 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact171 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact6 Shared00.fact6 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact172 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic1 _ _ _ fact88 fact171 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact173 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic1 _ _ _ fact172 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact174 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic63 _ _ Shared01.fact186 («conditional_rule.countable-power-separable» (X := (unitInterval)))
private theorem fact175 : TopologicalSpace.SeparableSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact174 Shared03.fact142 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact176 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact42 Shared00.fact42 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem fact177 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic1 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact178 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic1 _ _ _ fact177 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-separable» (X := (sp1)) (Y := (TopologyByExample.CombSpace)))
private theorem fact179 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic197 _ _ _ Shared01.fact177 Shared01.fact161 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
private theorem fact180 : LocallyConnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) :=
  propLogic29 _ _ _ fact179 Shared03.fact136 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact181 : LocallyConnectedSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact37 Shared00.fact37 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact182 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact183 : ¬(Subsingleton ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  propLogic8 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))))
private theorem fact184 : ¬(Subsingleton (Circle × Circle)) :=
  have h571 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h571
  have h572 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h572
  have _h570 : Nonempty (Circle × Circle) := inferInstance
  propLogic8 _ _ fact105 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem fact185 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic51 _ _ _ fact183 fact184 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact186 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic8 _ _ fact185 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp1)))
private theorem fact187 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact188 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
private theorem fact188 : ¬(TotallyDisconnectedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h581 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h582 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic61 _ _ _ fact187 («conditional_rule.product-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact189 : ¬(TotallyDisconnectedSpace (sp1)) :=
  have h585 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h585
  have h586 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h586
  have _h584 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h588 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h588
  have h589 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h589
  have _h587 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ fact188 («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact190 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact190 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
private theorem fact191 : ¬(TotallySeparatedSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h595 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h596 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic61 _ _ _ fact190 («conditional_rule.product-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact192 : ¬(TotallySeparatedSpace (sp1)) :=
  have h599 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h599
  have h600 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h600
  have _h598 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h602 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h602
  have h603 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h603
  have _h601 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ fact191 («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact193 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic75 _ _ Shared01.fact192 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
private theorem fact194 : ¬(ZeroDimensionalSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h609 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h610 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic61 _ _ _ fact193 («conditional_rule.product-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h613 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h613
  have h614 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h614
  have _h612 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h616 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h616
  have h617 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h617
  have _h615 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ fact194 («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic66 _ _ Shared01.fact172 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h623 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h624 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic61 _ _ _ fact196 («conditional_rule.product-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact198 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have h627 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h627
  have h628 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h628
  have _h626 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h630 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h630
  have h631 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h631
  have _h629 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ fact197 («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact199 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic7 _ _ fact147 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → unitInterval)))
private theorem fact200 : ¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h637 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h638 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic70 _ _ _ fact199 («conditional_rule.product-punctiform-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact201 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  have h641 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h641
  have h642 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h642
  have _h640 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h644 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h644
  have h645 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h645
  have _h643 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact200 («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact202 : ¬(TotallyDisconnectedSpace (Circle × Circle)) :=
  have _h649 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h650 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic202 _ _ Shared00.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact203 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  have h653 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h653
  have h654 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h654
  have _h652 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h656 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h656
  have h657 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h657
  have _h655 : Nonempty (Circle × Circle) := inferInstance
  propLogic54 _ _ _ _ _ _ _ _ _ _ _ _ _ fact89 fact96 fact102 fact202 («conditional_rule.product-cds-polish-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact204 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic58 _ _ _ _ fact133 fact115 fact128 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp1)) (h3 := h3))
private theorem fact205 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact204 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact206 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic131 _ _ _ _ _ _ fact120 fact140 fact133 fact94 fact115 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp1)))
private theorem fact207 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact205 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact208 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
private theorem fact209 : ¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) :=
  have _h669 : Nonempty (ℕ → unitInterval) := inferInstance
  have _h670 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic70 _ _ _ fact208 («conditional_rule.product-rigid-reflects» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact210 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  have h673 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h673
  have h674 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h674
  have _h672 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h676 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h676
  have h677 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h677
  have _h675 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ fact209 («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact211 : CompactSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact3 Shared00.fact3 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact212 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h683 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h684 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic252 _ _ _ Shared00.fact3 Shared00.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact213 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have h687 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h687
  have h688 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h688
  have _h686 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h690 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h690
  have h691 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h691
  have _h689 : Nonempty (Circle × Circle) := inferInstance
  propLogic215 _ _ _ _ _ fact211 fact212 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact214 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h695 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h696 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic202 _ _ Shared00.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
private theorem fact215 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  have h699 : Nonempty (ℕ → unitInterval) := inferInstance
  let : Nonempty (ℕ → unitInterval) := h699
  have h700 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  let : Nonempty TopologyByExample.RationalTangentDisc := h700
  have _h698 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  have h702 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h702
  have h703 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h703
  have _h701 : Nonempty (Circle × Circle) := inferInstance
  propLogic51 _ _ _ fact148 fact214 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (Circle × Circle)))
private theorem fact216 : ¬(PreconnectedSpace (sp3)) :=
  have h707 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h707
  have h708 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h708
  have _h706 : Nonempty (Circle × Circle) := inferInstance
  have _h709 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact217 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have h713 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h713
  have h714 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h714
  have _h712 : Nonempty (Circle × Circle) := inferInstance
  have _h715 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact218 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ _ Shared03.fact78 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact219 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic56 _ _ _ fact218 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact220 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic7 _ _ fact216 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact221 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact222 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic50 _ _ _ fact221 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact223 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic8 _ _ fact222 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact224 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact214 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact225 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic50 _ _ _ fact202 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact226 : ¬(TotallySeparatedSpace (Circle × Circle)) :=
  have _h733 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h734 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic202 _ _ Shared00.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (Circle)))
private theorem fact227 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic50 _ _ _ fact226 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact228 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h739 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h740 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic202 _ _ Shared00.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic50 _ _ _ fact228 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact230 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact231 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic56 _ _ _ fact230 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact232 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact77 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact233 : ¬(DiscreteTopology (sp3)) :=
  propLogic56 _ _ _ fact232 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact234 : ¬(TopologyByExample.PunctiformSpace (Circle × Circle)) :=
  have _h753 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h754 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic210 _ _ Shared00.fact39 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact235 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic50 _ _ _ fact234 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact236 : ¬(ContractibleSpace (sp3)) :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact237 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic8 _ _ fact216 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact238 : CompactSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact73 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact239 : CompactSpace (sp3) :=
  propLogic74 _ _ _ fact211 fact238 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact240 : RegularSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact99 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact241 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
private theorem fact242 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
private theorem fact243 : LocallyCompactSpace (sp3) :=
  propLogic74 _ _ _ fact90 fact242 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact244 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic64 _ _ Shared03.fact73 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
private theorem fact245 : SigmaCompactSpace (sp3) :=
  propLogic74 _ _ _ fact119 fact244 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact246 : T2Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact105 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact247 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact70 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact248 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact249 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact250 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic95 _ _ _ _ _ fact246 fact248 fact244 fact249 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
private theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic56 _ _ _ fact250 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact252 : ¬(TopologyByExample.HasIsolatedPoint (Circle × Circle)) :=
  propLogic202 _ _ Shared00.fact32 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (Circle)))
private theorem fact253 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact254 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic10 _ _ _ fact253 fact232 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
private theorem fact255 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic57 _ _ _ fact252 fact254 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact256 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have h797 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h797
  have h798 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h798
  have _h796 : Nonempty (Circle × Circle) := inferInstance
  have _h799 : Nonempty (ℕ → Bool) := inferInstance
  propLogic253 _ _ _ fact181 fact218 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact258 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
private theorem fact259 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact110 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact260 : SecondCountableTopology (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact101 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact261 : T1Space (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact106 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact262 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h811 : Nonempty (ℕ → Bool) := inferInstance
  propLogic97 _ _ _ _ _ _ fact238 fact259 fact260 fact261 fact254 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact263 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic1 _ _ _ fact258 fact262 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact264 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic7 _ _ fact257 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact265 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ _ _ fact259 fact247 fact260 fact232 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact266 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic55 _ _ _ fact265 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact267 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic112 _ _ _ _ _ fact211 fact238 fact212 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact268 : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
private theorem fact269 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic50 _ _ _ fact268 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact270 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact271 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic50 _ _ _ fact270 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact272 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) := TopologyByExample.PolishSpaces.torus_finiteDimensional
private theorem fact273 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
private theorem fact274 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
private theorem fact275 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
private theorem fact276 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic74 _ _ _ fact272 fact275 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact277 : TopologyByExample.CountableDimensionalSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact23 Shared00.fact23 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (Circle)))
private theorem fact278 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
private theorem fact279 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic74 _ _ _ fact277 fact278 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact280 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic254 _ _ _ _ _ Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact3 Shared00.fact15 Shared00.fact7 Shared00.fact22 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact281 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact282 : TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle) :=
  propLogic13 _ _ _ _ fact139 fact281 fact277 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle × Circle)))
private theorem fact283 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h847 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h846 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact283 h847
    exact h846
private theorem fact285 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic13 _ _ _ _ fact260 fact284 fact278 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
private theorem fact286 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic74 _ _ _ fact282 fact285 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic74 _ _ _ fact171 fact247 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact288 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic63 _ _ Shared03.fact102 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact289 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic74 _ _ _ fact176 fact288 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact290 : ¬(PreconnectedSpace (sp2)) :=
  have h859 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h859
  have h860 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h860
  have h858 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h858
  have _h857 : Nonempty (sp3) := inferInstance
  have h862 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h862
  have _h861 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h862
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact291 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have h867 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h867
  have h868 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h868
  have h866 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h866
  have _h865 : Nonempty (sp3) := inferInstance
  have h870 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h870
  have _h869 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h870
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact292 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic50 _ _ _ fact219 («conditional_rule.sum-locally-connected» (X := (sp3)) (Y := (Bool)))
private theorem fact293 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact294 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic50 _ _ _ fact222 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp3)) (Y := (Bool)))
private theorem fact295 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic8 _ _ fact294 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact296 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic50 _ _ _ fact224 («conditional_rule.sum-totally-path-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact297 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic50 _ _ _ fact225 («conditional_rule.sum-totally-disconnected» (X := (sp3)) (Y := (Bool)))
private theorem fact298 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic50 _ _ _ fact227 («conditional_rule.sum-totally-separated» (X := (sp3)) (Y := (Bool)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic50 _ _ _ fact229 («conditional_rule.sum-zero-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact300 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic50 _ _ _ fact231 («conditional_rule.sum-scattered» (X := (sp3)) (Y := (Bool)))
private theorem fact301 : ¬(DiscreteTopology (sp2)) :=
  propLogic50 _ _ _ fact233 («conditional_rule.sum-discrete» (X := (sp3)) (Y := (Bool)))
private theorem fact302 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic50 _ _ _ fact235 («conditional_rule.sum-punctiform» (X := (sp3)) (Y := (Bool)))
private theorem fact303 : ¬(ContractibleSpace (sp2)) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact304 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic8 _ _ fact290 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact305 : CompactSpace (sp2) :=
  propLogic74 _ _ _ fact239 Shared03.fact73 («conditional_rule.sum-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact306 : LocallyCompactSpace (sp2) :=
  propLogic74 _ _ _ fact243 Shared03.fact94 («conditional_rule.sum-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact307 : SigmaCompactSpace (sp2) :=
  propLogic74 _ _ _ fact245 Shared03.fact103 («conditional_rule.sum-sigma-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact308 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic56 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact309 : TopologyByExample.HasIsolatedPoint (sp2) :=
  propLogic81 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact310 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have h911 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h911
  have h912 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h912
  have h910 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h910
  have _h909 : Nonempty (sp3) := inferInstance
  have h914 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h914
  have _h913 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h914
    exact (inferInstance))
  propLogic82 _ _ _ fact219 Shared03.fact95 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact311 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact310 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact312 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic1 _ _ _ fact263 Shared03.fact82 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (sp3)) (Y := (Bool)))
private theorem fact313 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact311 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact314 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (sp3)) (Y := (Bool)))
private theorem fact315 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic112 _ _ _ _ _ fact239 Shared03.fact73 fact267 («conditional_rule.sum-linearly-orderable-compact» (X := (sp3)) (Y := (Bool)))
private theorem fact316 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic50 _ _ _ fact269 («conditional_rule.sum-embeddable-in-real-line» (X := (sp3)) (Y := (Bool)))
private theorem fact317 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic50 _ _ _ fact271 («conditional_rule.sum-dim-at-most-one» (X := (sp3)) (Y := (Bool)))
private theorem fact318 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic74 _ _ _ fact276 Shared03.fact86 («conditional_rule.sum-finite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact319 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic74 _ _ _ fact279 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact320 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic74 _ _ _ fact286 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp3)) (Y := (Bool)))
private theorem fact321 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic74 _ _ _ fact287 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (sp3)) (Y := (Bool)))
private theorem fact322 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic74 _ _ _ fact289 Shared03.fact102 («conditional_rule.sum-separable» (X := (sp3)) (Y := (Bool)))
private theorem fact323 : ¬(PreconnectedSpace (sp5)) :=
  have h942 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h942
  have h943 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h943
  have _h941 : Nonempty (Circle × Circle) := inferInstance
  have h945 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h945
  have _h944 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h945
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact324 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have h949 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h949
  have h950 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h950
  have _h948 : Nonempty (Circle × Circle) := inferInstance
  have h952 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h952
  have _h951 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h952
    exact (inferInstance))
  propLogic60 _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact325 : LocallyConnectedSpace (sp5) :=
  propLogic65 _ _ _ fact181 Shared03.fact95 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact326 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic7 _ _ fact323 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact327 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic61 _ _ _ fact221 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact328 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic8 _ _ fact327 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact329 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ fact214 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact330 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic61 _ _ _ fact202 («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact331 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic61 _ _ _ fact226 («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact332 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic61 _ _ _ fact228 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact333 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h972 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h973 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic202 _ _ Shared00.fact41 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact334 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic61 _ _ _ fact333 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact335 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h978 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic103 _ _ Shared00.fact25 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact336 : ¬(DiscreteTopology (sp5)) :=
  propLogic61 _ _ _ fact335 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact337 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic61 _ _ _ fact234 («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact338 : ¬(ContractibleSpace (sp5)) :=
  propLogic7 _ _ fact324 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact339 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic8 _ _ fact323 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact340 : CompactSpace (sp5) :=
  propLogic65 _ _ _ fact211 Shared03.fact73 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact341 : LocallyCompactSpace (sp5) :=
  propLogic65 _ _ _ fact90 Shared03.fact94 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact342 : SigmaCompactSpace (sp5) :=
  propLogic65 _ _ _ fact119 Shared03.fact103 («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact343 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic62 _ _ _ Shared03.fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact344 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic98 _ _ _ Shared03.fact90 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact345 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have h999 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h999
  have h1000 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1000
  have _h998 : Nonempty (Circle × Circle) := inferInstance
  have h1002 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1002
  have _h1001 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1002
    exact (inferInstance))
  propLogic110 _ _ _ _ _ fact202 Shared03.fact97 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact346 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact345 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact347 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic29 _ _ _ fact258 Shared03.fact82 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact348 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact349 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic107 _ _ _ Shared03.fact100 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact350 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic113 _ _ _ _ _ fact211 Shared03.fact73 fact212 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact351 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic61 _ _ _ fact268 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact352 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic61 _ _ _ fact270 («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact353 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic65 _ _ _ fact272 Shared03.fact86 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact354 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic65 _ _ _ fact277 Shared03.fact84 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact355 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic65 _ _ _ fact282 Shared03.fact109 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact356 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic65 _ _ _ fact171 Shared03.fact70 («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact357 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic65 _ _ _ fact176 Shared03.fact102 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact358 : ¬(PreconnectedSpace (sp4)) :=
  have h1030 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1030
  have _h1029 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1030
    exact (inferInstance))
  have h1032 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1032
  have h1033 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1033
  have _h1031 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ Shared03.fact78 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact359 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have h1037 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1037
  have _h1036 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1037
    exact (inferInstance))
  have h1039 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1039
  have h1040 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1040
  have _h1038 : Nonempty (Circle × Circle) := inferInstance
  propLogic50 _ _ _ Shared03.fact79 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact360 : LocallyConnectedSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact95 fact181 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact361 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic51 _ _ _ Shared03.fact77 fact184 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact362 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic8 _ _ fact361 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp4)))
private theorem fact363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have h1050 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1050
  have _h1049 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1050
    exact (inferInstance))
  have h1052 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1052
  have h1053 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1053
  have _h1051 : Nonempty (Circle × Circle) := inferInstance
  propLogic56 _ _ _ fact214 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact364 : ¬(TotallyDisconnectedSpace (sp4)) :=
  have h1057 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1057
  have _h1056 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1057
    exact (inferInstance))
  have h1059 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1059
  have h1060 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1060
  have _h1058 : Nonempty (Circle × Circle) := inferInstance
  propLogic56 _ _ _ fact202 («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact365 : ¬(TotallySeparatedSpace (sp4)) :=
  have h1064 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1064
  have _h1063 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1064
    exact (inferInstance))
  have h1066 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1066
  have h1067 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1067
  have _h1065 : Nonempty (Circle × Circle) := inferInstance
  propLogic56 _ _ _ fact226 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h1071 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1071
  have _h1070 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1071
    exact (inferInstance))
  have h1073 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1073
  have h1074 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1074
  have _h1072 : Nonempty (Circle × Circle) := inferInstance
  propLogic56 _ _ _ fact228 («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact367 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have h1078 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1078
  have _h1077 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1078
    exact (inferInstance))
  have h1080 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1080
  have h1081 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1081
  have _h1079 : Nonempty (Circle × Circle) := inferInstance
  propLogic56 _ _ _ fact333 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact368 : ¬(DiscreteTopology (sp4)) :=
  have h1085 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1085
  have _h1084 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1085
    exact (inferInstance))
  propLogic52 _ _ fact335 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact369 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  have h1089 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1089
  have _h1088 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1089
    exact (inferInstance))
  have h1091 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1091
  have h1092 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1092
  have _h1090 : Nonempty (Circle × Circle) := inferInstance
  propLogic55 _ _ _ fact234 («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact370 : SigmaCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact103 fact119 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact371 : RegularSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact14 Shared00.fact14 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact372 : RegularSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact99 fact371 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact373 : T1Space (sp4) :=
  propLogic1 _ _ _ Shared03.fact106 fact97 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact374 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  have h1105 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1105
  have _h1104 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1105
    exact (inferInstance))
  have h1107 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1107
  have h1108 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1108
  have _h1106 : Nonempty (Circle × Circle) := inferInstance
  propLogic55 _ _ _ fact270 («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact375 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic19 _ _ _ _ _ fact370 fact372 fact373 fact374 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp4)))
private theorem fact376 : ¬(ContractibleSpace (sp4)) :=
  propLogic50 _ _ _ Shared03.fact80 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact377 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic53 _ _ _ Shared03.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact378 : CompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact73 fact211 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact379 : LocallyCompactSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact94 fact90 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact380 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared03.fact96 fact127 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact381 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic56 _ _ _ fact252 («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact382 : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic221 _ _ Shared00.fact31 Shared00.fact31 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem fact383 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact92 fact382 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact384 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem fact385 : TopologyByExample.BihomogeneousSpace (Circle × Circle) :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × Circle)))
private theorem fact386 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact72 fact385 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact387 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic233 _ _ _ _ _ Shared03.fact69 fact258 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact388 : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) :=
  propLogic1 _ _ _ Shared03.fact66 fact384 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact389 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have h1137 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1137
  have _h1136 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1137
    exact (inferInstance))
  have h1139 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1139
  have h1140 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1140
  have _h1138 : Nonempty (Circle × Circle) := inferInstance
  propLogic53 _ _ _ Shared03.fact100 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact390 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have h1144 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1144
  have _h1143 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1144
    exact (inferInstance))
  have h1146 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1146
  have h1147 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1147
  have _h1145 : Nonempty (Circle × Circle) := inferInstance
  propLogic215 _ _ _ _ _ fact211 fact212 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact391 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  have h1151 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1151
  have _h1150 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1151
    exact (inferInstance))
  have h1153 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1153
  have h1154 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h1154
  have _h1152 : Nonempty (Circle × Circle) := inferInstance
  propLogic55 _ _ _ fact268 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact392 : TopologyByExample.FiniteDimensionalSpace (sp4) :=
  propLogic234 _ _ _ _ _ _ _ _ Shared03.fact69 fact272 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact393 : TopologyByExample.CountableDimensionalSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact84 fact277 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact394 : SecondCountableTopology (sp4) :=
  propLogic1 _ _ _ Shared03.fact101 fact139 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact395 : CompletelyNormalSpace (sp4) :=
  have h1165 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1165
  have _h1164 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1165
    exact (inferInstance))
  propLogic72 _ _ _ Shared03.fact69 fact281 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic13 _ _ _ _ fact394 fact395 fact393 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp4)))
private theorem fact397 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact70 fact171 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact398 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic1 _ _ _ Shared03.fact102 fact176 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact399 : ¬(TopologyByExample.BiconnectedSpace (Circle × Circle)) :=
  propLogic225 _ _ Shared00.fact29 Shared00.fact29 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact400 : ¬(TopologyByExample.HasDispersionPoint (Circle × Circle)) :=
  propLogic8 _ _ fact221 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (Circle × Circle)))
private theorem fact401 : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic210 _ _ Shared00.fact30 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
private theorem fact402 : ¬(TopologyByExample.RigidSpace (Circle × Circle)) :=
  have _h1179 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1180 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic210 _ _ Shared00.fact40 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (Circle)))
private theorem fact403 : PreconnectedSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.preconnectedSpace
private theorem fact404 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
private theorem fact405 : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
private theorem fact406 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
private theorem fact407 : TopologicalSpace.MetrizableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact408 : T2Space TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact409 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem fact410 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic17 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact411 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic8 _ _ fact410 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact412 : ¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact409 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact413 : ¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic8 _ _ fact412 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact414 : ¬(IndiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact404 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact415 : ¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic25 _ _ _ fact403 fact414 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact416 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic6 _ _ _ fact407 fact415 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact417 : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
private theorem fact418 : ¬(DiscreteTopology TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact419 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact409 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact420 : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
private theorem fact421 : ¬(ContractibleSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact404 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact422 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve := TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
private theorem fact423 : ¬(CompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact424 : ¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact425 : SigmaCompactSpace TopologyByExample.TopologistsSineCurve := TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
private theorem fact426 : BaireSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact406 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact427 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic21 _ _ _ _ _ fact408 fact426 fact425 fact422 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact428 : T1Space TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact429 : ¬(Subsingleton TopologyByExample.TopologistsSineCurve) :=
  propLogic8 _ _ fact418 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact430 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve) :=
  propLogic27 _ _ _ _ fact403 fact428 fact429 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact431 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
private theorem fact432 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact431 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact433 : LindelofSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact425 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact434 : TopologicalSpace.SeparableSpace TopologyByExample.TopologistsSineCurve :=
  propLogic28 _ _ _ fact407 fact433 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact435 : SecondCountableTopology TopologyByExample.TopologistsSineCurve :=
  propLogic4 _ _ _ fact407 fact434 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact436 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
  propLogic23 _ _ _ _ _ fact403 fact435 fact426 fact431 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact437 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve) :=
  propLogic7 _ _ fact432 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact438 : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := by
  have h1233 : (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.TopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) := by
    clear * - 
    let X : Type _ := TopologyByExample.TopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.TopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)
  have h1232 : ¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.TopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) fact403 fact405 h1233
  exact h1232
private theorem fact440 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) := TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
private theorem fact441 : RegularSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact442 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve :=
  propLogic3 _ _ _ _ _ fact425 fact441 fact428 fact420 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact443 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact444 : TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic5 _ _ _ _ fact443 fact435 fact441 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact445 : PerfectlyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact446 : CompletelyNormalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic2 _ _ fact445 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact447 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve :=
  propLogic13 _ _ _ _ fact435 fact446 fact444 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.TopologistsSineCurve)))
private theorem fact448 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
private theorem fact449 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact450 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
private theorem fact451 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact450 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact452 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
private theorem fact453 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
private theorem fact454 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1254 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic8 _ _ fact453 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
private theorem fact455 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ _ fact450 fact454 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact456 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ fact455 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact457 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic26 _ _ _ fact451 fact454 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact458 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact452 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact459 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic25 _ _ _ fact449 fact458 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact460 : ¬(TotallySeparatedSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ fact459 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact461 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic8 _ _ fact452 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact462 : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact461 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact463 : ¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle) :=
  propLogic25 _ _ _ fact449 fact462 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
private theorem fact464 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogic9 _ _ _ fact450 fact454 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact465 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact466 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
private theorem fact467 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
private theorem fact468 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
private theorem fact469 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact470 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
private theorem fact471 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact472 : LocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic1 _ _ _ fact470 fact471 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact473 : SigmaCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact474 : T2Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
private theorem fact475 : BaireSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact468 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.WarsawCircle)))
private theorem fact476 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle) :=
  propLogic21 _ _ _ _ _ fact474 fact475 fact473 fact448 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.WarsawCircle)))
private theorem fact477 : T1Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact474 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
private theorem fact478 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle) :=
  propLogic27 _ _ _ _ fact449 fact477 fact454 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
private theorem fact479 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
private theorem fact480 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact479 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact481 : LindelofSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.WarsawCircle)))
private theorem fact482 : TopologicalSpace.SeparableSpace TopologyByExample.WarsawCircle :=
  propLogic28 _ _ _ fact469 fact481 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact483 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle) :=
  propLogic39 _ _ _ _ _ _ fact468 fact482 fact449 fact472 fact452 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
private theorem fact484 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle) :=
  propLogic7 _ _ fact480 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.WarsawCircle)))
private theorem fact485 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := by
  have h1308 : (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) → (PreconnectedSpace TopologyByExample.WarsawCircle) → (LocallyConnectedSpace TopologyByExample.WarsawCircle) := by
    clear * - 
    let X : Type _ := TopologyByExample.WarsawCircle
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.WarsawCircle := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.WarsawCircle)
  have h1307 : ¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.WarsawCircle) (∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.WarsawCircle) fact449 fact452 h1308
  exact h1307
private theorem fact487 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
private theorem fact488 : TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ _ _ fact473 fact470 fact477 fact466 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.WarsawCircle)))
private theorem fact489 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact488 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact490 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
private theorem fact491 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.WarsawCircle)))
private theorem fact492 : SecondCountableTopology TopologyByExample.WarsawCircle :=
  propLogic4 _ _ _ fact490 fact491 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.WarsawCircle)))
private theorem fact493 : TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic5 _ _ _ _ fact489 fact492 fact470 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact494 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact495 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact494 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
private theorem fact496 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle :=
  propLogic13 _ _ _ _ fact492 fact495 fact493 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.WarsawCircle)))
private theorem fact497 : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_preconnected_space
private theorem fact498 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact497 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact499 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
private theorem fact500 : LocallyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact499 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact501 : LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact500 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact502 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact497 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact503 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact502 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact504 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
private theorem fact505 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact504 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact506 : ¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact505 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact507 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.metrizable_space
private theorem fact508 : T2Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact509 : T1Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact508 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact510 : T0Space TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact509 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact511 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic26 _ _ _ fact510 fact506 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact512 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
private theorem fact513 : ¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact512 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact514 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic11 _ _ _ fact499 fact513 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact515 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact504 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact516 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
private theorem fact517 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact518 : ¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact498 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact519 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic8 _ _ fact497 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact520 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.ClosedRealRaySums.not_compact_space
private theorem fact521 : RegularSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact522 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
private theorem fact523 : WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact522 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact524 : LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact521 fact523 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact525 : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact522 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ClosedRealRaySums.Space)) (h1 := h1))
private theorem fact526 : BaireSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact521 fact523 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact527 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
private theorem fact528 : ¬(Subsingleton TopologyByExample.ClosedRealRaySums.Space) :=
  have _h1373 : Nonempty TopologyByExample.ClosedRealRaySums.Space := TopologyByExample.ClosedRealRaySums.nonempty_space
  propLogic8 _ _ fact527 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact529 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic16 _ _ _ _ _ fact508 fact526 fact525 fact528 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact530 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
private theorem fact531 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact530 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact532 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space) :=
  propLogic7 _ _ fact531 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact533 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
private theorem fact534 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder := TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
private theorem fact535 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact536 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact537 : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact538 : LindelofSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic2 _ _ fact525 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact539 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic28 _ _ _ fact507 fact538 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact540 : SecondCountableTopology TopologyByExample.ClosedRealRaySums.Space :=
  propLogic4 _ _ _ fact507 fact539 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := by
  first
  | infer_instance
  |
    have h1394 : (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedRealRaySums.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space)
    have h1393 : CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space := propLogic2 (CompletelyNormalSpace TopologyByExample.ClosedRealRaySums.Space) (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) fact534 h1394
    exact h1393
private theorem fact542 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic13 _ _ _ _ fact540 fact541 fact537 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact543 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
  propLogic1 _ _ _ fact507 fact523 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedRealRaySums.Space)))
private theorem fact544 : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogic41 _ _ _ Shared01.fact174 Shared01.fact167 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
private theorem fact545 : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogic8 _ _ fact544 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
private theorem fact546 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact547 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic7 _ _ fact546 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact548 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic7 _ _ fact547 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
-- 0010000000000000000000000000000: sum(real-power, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(PreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ → ℝ) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(CompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℝ) ⊕ (unitInterval)), @OrderTopology ((ℕ → ℝ) ⊕ (unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℝ) ⊕ (unitInterval)))) := ⟨fact0, fact1, fact3, fact4, fact7, fact9, fact11, fact13, fact15, fact17, fact19, fact21, fact6, fact22, fact23, fact25, fact28, fact30, fact31, fact34, fact35, fact36, fact38, fact39, fact42, fact47, fact46, fact56, fact57, fact58, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((ℕ → ℝ) ⊕ (unitInterval)) = (fun i ↦ (4 : Nat).testBit i.val) :=
  Core.mk_realises 4 (dec_false fact0) (dec_false fact1) (dec_true fact3) (dec_false fact4) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact6) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact42) (dec_false fact47) (dec_false fact46) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4 : Nat).testBit i.val) :=
  ⟨((ℕ → ℝ) ⊕ (unitInterval)), inferInstance, ⟨fact61, fact62⟩, realises3⟩
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨fact67, fact72, fact73, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact104, fact107, fact110, fact113, fact116, fact121, fact129, fact130, fact135, fact136, fact143, fact144, fact145, fact146, fact150, fact161, fact164, fact167, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true fact67) (dec_true fact72) (dec_false fact73) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact104) (dec_false fact107) (dec_false fact110) (dec_false fact113) (dec_false fact116) (dec_true fact121) (dec_false fact129) (dec_false fact130) (dec_false fact135) (dec_false fact136) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact150) (dec_false fact161) (dec_false fact164) (dec_false fact167) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨fact173, fact178⟩, realises11⟩
-- 1110000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)))) := ⟨fact66, fact71, fact182, fact185, fact186, fact149, fact189, fact192, fact195, fact198, fact76, fact201, fact203, fact106, fact109, fact112, fact115, fact120, fact128, fact103, fact204, fact205, fact206, fact207, fact210, fact213, fact215, fact160, fact163, fact166, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) = (fun i ↦ (131079 : Nat).testBit i.val) :=
  Core.mk_realises 131079 (dec_true fact66) (dec_true fact71) (dec_true fact182) (dec_false fact185) (dec_false fact186) (dec_false fact149) (dec_false fact189) (dec_false fact192) (dec_false fact195) (dec_false fact198) (dec_false fact76) (dec_false fact201) (dec_false fact203) (dec_false fact106) (dec_false fact109) (dec_false fact112) (dec_false fact115) (dec_true fact120) (dec_false fact128) (dec_false fact103) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact210) (dec_false fact213) (dec_false fact215) (dec_false fact160) (dec_false fact163) (dec_false fact166) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131079 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)), inferInstance, ⟨fact172, fact177⟩, realises13⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨fact216, fact217, fact219, fact220, fact223, fact224, fact225, fact227, fact229, fact231, fact233, fact235, fact222, fact236, fact237, fact239, fact243, fact245, fact251, fact255, fact256, fact257, fact263, fact264, fact266, fact267, fact269, fact271, fact276, fact279, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false fact216) (dec_false fact217) (dec_false fact219) (dec_false fact220) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_false fact222) (dec_false fact236) (dec_false fact237) (dec_true fact239) (dec_true fact243) (dec_true fact245) (dec_false fact251) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact263) (dec_false fact264) (dec_false fact266) (dec_false fact267) (dec_false fact269) (dec_false fact271) (dec_true fact276) (dec_true fact279) (dec_true fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨fact287, fact289⟩, realises88⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨fact290, fact291, fact292, fact293, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact294, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact294) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨fact321, fact322⟩, realises92⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact323, fact324, fact325, fact326, fact328, fact329, fact330, fact331, fact332, fact334, fact336, fact337, fact327, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact334) (dec_false fact336) (dec_false fact337) (dec_false fact327) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_true fact354) (dec_true fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨fact356, fact357⟩, realises93⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact375, fact376, fact377, fact378, fact379, fact370, fact380, fact381, fact383, fact386, fact387, fact388, fact389, fact390, fact391, fact374, fact392, fact393, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_true fact379) (dec_true fact370) (dec_false fact380) (dec_false fact381) (dec_true fact383) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact374) (dec_true fact392) (dec_true fact393) (dec_true fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨fact397, fact398⟩, realises98⟩
-- 1110000000000001110011110000111: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (PreconnectedSpace (Circle × Circle)) ∧ (TopologyByExample.PathPreconnectedSpace (Circle × Circle)) ∧ (LocallyConnectedSpace (Circle × Circle)) ∧ (¬(TopologyByExample.BiconnectedSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasDispersionPoint (Circle × Circle))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallyDisconnectedSpace (Circle × Circle))) ∧ (¬(TotallySeparatedSpace (Circle × Circle))) ∧ (¬(ZeroDimensionalSpace (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (Circle × Circle))) ∧ (¬(DiscreteTopology (Circle × Circle))) ∧ (¬(TopologyByExample.PunctiformSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle))) ∧ (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (CompactSpace (Circle × Circle)) ∧ (LocallyCompactSpace (Circle × Circle)) ∧ (SigmaCompactSpace (Circle × Circle)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × Circle))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.BihomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (¬(TopologyByExample.RigidSpace (Circle × Circle))) ∧ (¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.CountableDimensionalSpace (Circle × Circle)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Circle × Circle)) := ⟨fact65, fact70, fact181, fact399, fact400, fact214, fact202, fact226, fact228, fact333, fact335, fact234, fact221, fact105, fact401, fact211, fact90, fact119, fact127, fact252, fact382, fact385, fact258, fact384, fact402, fact212, fact268, fact270, fact272, fact277, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow (Circle × Circle) = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  Core.mk_realises 1895006215 (dec_true fact65) (dec_true fact70) (dec_true fact181) (dec_false fact399) (dec_false fact400) (dec_false fact214) (dec_false fact202) (dec_false fact226) (dec_false fact228) (dec_false fact333) (dec_false fact335) (dec_false fact234) (dec_false fact221) (dec_false fact105) (dec_false fact401) (dec_true fact211) (dec_true fact90) (dec_true fact119) (dec_false fact127) (dec_false fact252) (dec_true fact382) (dec_true fact385) (dec_true fact258) (dec_true fact384) (dec_false fact402) (dec_false fact212) (dec_false fact268) (dec_false fact270) (dec_true fact272) (dec_true fact277) (dec_true fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006215 : Nat).testBit i.val) :=
  ⟨(Circle × Circle), inferInstance, ⟨fact171, fact176⟩, realises99⟩
-- 1000000000001010010000000001111: topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (PreconnectedSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve) ∧ (¬(CompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(LocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (SigmaCompactSpace TopologyByExample.TopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TopologistsSineCurve, @OrderTopology TopologyByExample.TopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.TopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.TopologistsSineCurve) := ⟨fact403, fact404, fact405, fact410, fact411, fact409, fact412, fact413, fact415, fact416, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact427, fact430, fact431, fact432, fact436, fact437, fact438, fact439, fact440, fact442, fact443, fact444, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow (TopologyByExample.TopologistsSineCurve) = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  Core.mk_realises 2013417473 (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact410) (dec_false fact411) (dec_false fact409) (dec_false fact412) (dec_false fact413) (dec_false fact415) (dec_false fact416) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact427) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_true fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013417473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TopologistsSineCurve), inferInstance, ⟨fact406, fact434⟩, realises110⟩
-- 1100000000001011110000000001111: warsaw-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (PreconnectedSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle) ∧ (¬(LocallyConnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle)) ∧ (¬(TotallySeparatedSpace TopologyByExample.WarsawCircle)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle)) ∧ (¬(DiscreteTopology TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle) ∧ (¬(ContractibleSpace TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle) ∧ (CompactSpace TopologyByExample.WarsawCircle) ∧ (LocallyCompactSpace TopologyByExample.WarsawCircle) ∧ (SigmaCompactSpace TopologyByExample.WarsawCircle) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WarsawCircle)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle)) ∧ (¬(∃ o : LinearOrder TopologyByExample.WarsawCircle, @OrderTopology TopologyByExample.WarsawCircle _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.WarsawCircle) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.WarsawCircle) := ⟨fact449, fact451, fact452, fact455, fact456, fact457, fact459, fact460, fact463, fact464, fact458, fact465, fact466, fact453, fact448, fact467, fact472, fact473, fact476, fact478, fact479, fact480, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact493, fact496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (TopologyByExample.WarsawCircle) = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  Core.mk_realises 2013515779 (dec_true fact449) (dec_true fact451) (dec_false fact452) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact459) (dec_false fact460) (dec_false fact463) (dec_false fact464) (dec_false fact458) (dec_false fact465) (dec_true fact466) (dec_false fact453) (dec_true fact448) (dec_true fact467) (dec_true fact472) (dec_true fact473) (dec_false fact476) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_true fact489) (dec_true fact493) (dec_true fact496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515779 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.WarsawCircle), inferInstance, ⟨fact468, fact482⟩, realises123⟩
-- 0010000000001000110000000111111: two-closed-rays-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyConnectedSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(ContractibleSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (LocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedRealRaySums.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedRealRaySums.Space) := ⟨fact497, fact498, fact501, fact502, fact503, fact504, fact505, fact506, fact511, fact514, fact513, fact515, fact517, fact518, fact519, fact520, fact524, fact525, fact529, fact527, fact530, fact531, fact512, fact532, fact533, fact534, fact516, fact535, fact536, fact537, fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.ClosedRealRaySums.Space) = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  Core.mk_realises 2114129924 (dec_false fact497) (dec_false fact498) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact511) (dec_false fact514) (dec_false fact513) (dec_false fact515) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact524) (dec_true fact525) (dec_false fact529) (dec_false fact527) (dec_false fact530) (dec_false fact531) (dec_false fact512) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact516) (dec_true fact535) (dec_true fact536) (dec_true fact537) (dec_true fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129924 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedRealRaySums.Space), inferInstance, ⟨fact543, fact539⟩, realises161⟩
-- 1110000000001111110000000111111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (PreconnectedSpace unitInterval) ∧ (TopologyByExample.PathPreconnectedSpace unitInterval) ∧ (LocallyConnectedSpace unitInterval) ∧ (¬(TopologyByExample.BiconnectedSpace unitInterval)) ∧ (¬(TopologyByExample.HasDispersionPoint unitInterval)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval)) ∧ (¬(TotallyDisconnectedSpace unitInterval)) ∧ (¬(TotallySeparatedSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(TopologyByExample.PunctiformSpace unitInterval)) ∧ (TopologyByExample.HasCountableDispersionSet unitInterval) ∧ (ContractibleSpace unitInterval) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (CompactSpace unitInterval) ∧ (LocallyCompactSpace unitInterval) ∧ (SigmaCompactSpace unitInterval) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace unitInterval)) ∧ (¬(TopologyByExample.HasIsolatedPoint unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine unitInterval) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (TopologyByExample.FiniteDimensionalSpace unitInterval) ∧ (TopologyByExample.CountableDimensionalSpace unitInterval) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval) := ⟨Shared01.fact161, Shared01.fact180, Shared01.fact177, fact544, fact545, Shared01.fact189, Shared01.fact188, Shared01.fact190, Shared01.fact192, Shared01.fact183, Shared01.fact167, Shared01.fact181, Shared01.fact169, Shared01.fact162, Shared01.fact160, Shared01.fact151, Shared01.fact175, Shared01.fact178, Shared01.fact179, Shared01.fact173, fact546, fact547, Shared01.fact163, fact548, Shared01.fact182, Shared01.fact158, Shared01.fact164, Shared01.fact166, Shared01.fact168, Shared01.fact165, Shared01.fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow (unitInterval) = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  Core.mk_realises 2114187271 (dec_true Shared01.fact161) (dec_true Shared01.fact180) (dec_true Shared01.fact177) (dec_false fact544) (dec_false fact545) (dec_false Shared01.fact189) (dec_false Shared01.fact188) (dec_false Shared01.fact190) (dec_false Shared01.fact192) (dec_false Shared01.fact183) (dec_false Shared01.fact167) (dec_false Shared01.fact181) (dec_true Shared01.fact169) (dec_true Shared01.fact162) (dec_true Shared01.fact160) (dec_true Shared01.fact151) (dec_true Shared01.fact175) (dec_true Shared01.fact178) (dec_false Shared01.fact179) (dec_false Shared01.fact173) (dec_false fact546) (dec_false fact547) (dec_false Shared01.fact163) (dec_false fact548) (dec_false Shared01.fact182) (dec_true Shared01.fact158) (dec_true Shared01.fact164) (dec_true Shared01.fact166) (dec_true Shared01.fact168) (dec_true Shared01.fact165) (dec_true Shared01.fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114187271 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨Shared01.fact157, Shared01.fact186⟩, realises165⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
