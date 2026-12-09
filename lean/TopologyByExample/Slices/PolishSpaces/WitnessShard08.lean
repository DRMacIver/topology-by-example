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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesClassic3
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp1 := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp2 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev sp3 := (TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp4 := (ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)
private noncomputable abbrev sp5 := (ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp8 := (Circle) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp9 := (Circle) ⊕ (TopologyByExample.MetricFan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → unitInterval) := by
  have h2 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.InfiniteCage := by
  have h4 : Nonempty TopologyByExample.InfiniteCage := inferInstance
  exact h4
private theorem fact2 : ¬(PreconnectedSpace (sp4)) :=
  have _h3 : Nonempty (ℕ → unitInterval) := condition0
  have _h5 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact5 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic33 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic40 _ _ _ Shared01.fact76 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact96 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact107 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact109 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact112 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact99 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(DiscreteTopology (sp4)) :=
  propLogic40 _ _ _ Shared01.fact74 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact97 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact16 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact19 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(CompactSpace (sp4)) :=
  propLogic33 _ _ _ fact19 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact21 : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact22 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic33 _ _ _ fact21 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact23 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact24 : SigmaCompactSpace (sp4) :=
  propLogic56 _ _ _ Shared01.fact88 fact23 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact89 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact26 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact28 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact29 : T2Space TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact30 : T1Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact31 : ¬(DiscreteTopology TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact32 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.InfiniteCage)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic28 _ _ _ _ fact26 fact30 fact32 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic45 _ _ _ Shared01.fact78 fact33 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h64 : Nonempty (ℕ → unitInterval) := condition0
  have _h65 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic207 _ _ _ Shared01.fact85 fact4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact37 : LindelofSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteCage)))
private theorem fact38 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic31 _ _ _ fact28 fact37 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact39 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic9 _ _ _ fact28 fact38 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact40 : SecondCountableTopology (sp4) :=
  propLogic56 _ _ _ Shared01.fact65 fact39 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact41 : T2Space (sp4) :=
  propLogic56 _ _ _ Shared01.fact87 fact29 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact42 : BaireSpace TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteCage)))
private theorem fact43 : BaireSpace (sp4) :=
  propLogic56 _ _ _ Shared01.fact51 fact42 («conditional_rule.sum-baire» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic88 _ _ _ _ _ _ fact24 fact40 fact41 fact43 fact22 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact46 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic47 _ _ _ Shared01.fact98 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact47 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic40 _ _ _ Shared01.fact75 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h92 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h89 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact40 fact47 h92
  exact h89
private theorem fact49 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact71 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact50 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact70 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact67 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact52 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4)) :=
  propLogic40 _ _ _ Shared01.fact66 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic56 _ _ _ Shared01.fact50 fact27 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact54 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic56 _ _ _ Shared01.fact101 fact38 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty TopologyByExample.InfiniteBroom := by
  have h106 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty TopologyByExample.PolCompactum := by
  have h108 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h108
private theorem fact57 : ¬(PreconnectedSpace (sp3)) :=
  have _h107 : Nonempty TopologyByExample.InfiniteBroom := condition55
  have _h109 : Nonempty TopologyByExample.PolCompactum := condition56
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact58 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h112 : Nonempty TopologyByExample.InfiniteBroom := condition55
  have _h113 : Nonempty TopologyByExample.PolCompactum := condition56
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact59 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
private theorem fact60 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic99 _ _ _ fact59 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact61 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact62 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic101 _ _ _ Shared02.fact194 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact63 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact64 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
private theorem fact65 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic99 _ _ _ fact64 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact66 : ¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact67 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic99 _ _ _ fact66 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact68 : ¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact69 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic99 _ _ _ fact68 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact70 : PreconnectedSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.preconnectedSpace
private theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
private theorem fact72 : ¬(IndiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact73 : ¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom) :=
  propLogic32 _ _ _ fact70 fact72 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic99 _ _ _ fact73 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact75 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
private theorem fact76 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact77 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom) :=
  propLogic23 _ _ _ fact76 fact73 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact78 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic99 _ _ _ fact77 («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact79 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) := TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
private theorem fact80 : ¬(DiscreteTopology TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact81 : ¬(DiscreteTopology (sp3)) :=
  propLogic99 _ _ _ fact80 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact82 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact83 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic99 _ _ _ fact82 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact84 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact85 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact86 : ¬(CompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact87 : ¬(CompactSpace (sp3)) :=
  propLogic99 _ _ _ fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact88 : ¬(LocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact89 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ fact88 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact90 : SigmaCompactSpace TopologyByExample.InfiniteBroom := TopologyByExample.InfiniteBroom.sigmaCompactSpace
private theorem fact91 : SigmaCompactSpace (sp3) :=
  propLogic98 _ _ _ fact90 Shared02.fact191 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact92 : T2Space TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact93 : BaireSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact94 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
private theorem fact95 : ¬(Subsingleton TopologyByExample.InfiniteBroom) :=
  have _h174 : Nonempty TopologyByExample.InfiniteBroom := condition55
  propLogic5 _ _ fact94 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact96 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
  propLogic29 _ _ _ _ _ fact92 fact93 fact90 fact95 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact97 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic99 _ _ _ fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact98 : TopologyByExample.HasIsolatedPoint (sp3) :=
  propLogic102 _ _ _ Shared02.fact195 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact99 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic188 _ _ _ _ _ _ _ _ _ _ _ _ _ fact80 Shared02.fact195 («conditional_rule.sum-discrete-crowded-symmetry» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact100 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact101 : LindelofSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact102 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteBroom :=
  propLogic31 _ _ _ fact76 fact101 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact103 : SecondCountableTopology TopologyByExample.InfiniteBroom :=
  propLogic9 _ _ _ fact76 fact102 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact104 : SecondCountableTopology (sp3) :=
  propLogic98 _ _ _ fact103 Shared02.fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact105 : T2Space (sp3) :=
  propLogic98 _ _ _ fact92 Shared02.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact106 : BaireSpace TopologyByExample.PolCompactum :=
  propLogic10 _ _ _ Shared02.fact185 Shared02.fact188 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.PolCompactum)))
private theorem fact107 : BaireSpace (sp3) :=
  propLogic98 _ _ _ fact93 fact106 («conditional_rule.sum-baire» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact108 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic88 _ _ _ _ _ _ fact91 fact104 fact105 fact107 fact89 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact110 : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic117 _ _ _ fact110 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact112 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
private theorem fact113 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic99 _ _ _ fact112 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h207 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h204 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact104 fact113 h207
  exact h204
private theorem fact115 : ¬(TopologyByExample.DimAtMostOneSpace (sp3)) :=
  propLogic101 _ _ _ Shared02.fact190 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact116 : ¬(TopologyByExample.FiniteDimensionalSpace (sp3)) :=
  propLogic101 _ _ _ Shared02.fact189 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact117 : ¬(TopologyByExample.CountableDimensionalSpace (sp3)) :=
  propLogic101 _ _ _ Shared02.fact184 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact118 : PerfectlyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact119 : CompletelyNormalSpace TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact120 : RegularSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact121 : T1Space TopologyByExample.InfiniteBroom :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact122 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom := TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
private theorem fact123 : TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom :=
  propLogic21 _ _ _ _ _ fact90 fact120 fact121 fact122 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact124 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact125 : TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic22 _ _ _ _ fact124 fact103 fact120 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact126 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom :=
  propLogic20 _ _ _ _ fact103 fact119 fact125 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact127 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic98 _ _ _ fact126 Shared02.fact197 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact128 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic98 _ _ _ fact75 Shared02.fact183 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact129 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic98 _ _ _ fact102 Shared02.fact196 («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty TopologyByExample.DisjointCubes := by
  have h237 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h239 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h239
private theorem fact132 : ¬(PreconnectedSpace (sp1)) :=
  have _h238 : Nonempty TopologyByExample.DisjointCubes := condition130
  have _h240 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition131
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact133 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h243 : Nonempty TopologyByExample.DisjointCubes := condition130
  have _h244 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition131
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact134 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact135 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact136 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact137 : LocallyConnectedSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact297 fact136 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact138 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact139 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic99 _ _ _ Shared02.fact126 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact140 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact141 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact142 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact142 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact143 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact146 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact144 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact145 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact143 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact146 : ¬(DiscreteTopology (sp1)) :=
  propLogic99 _ _ _ Shared02.fact124 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact147 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact139 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact148 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact149 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact150 : ¬(CompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared02.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact151 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact152 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact153 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic101 _ _ _ fact152 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact154 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact155 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic101 _ _ _ fact154 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact156 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact306 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact157 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact158 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic16 _ _ fact157 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact159 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic100 _ _ _ Shared03.fact285 fact158 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact160 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h291 : Nonempty TopologyByExample.DisjointCubes := condition130
  have _h292 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition131
  propLogic135 _ _ _ Shared03.fact295 fact157 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact161 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact160 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact162 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact163 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact164 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ _ Shared03.fact284 fact163 Shared03.fact295 fact157 Shared03.fact286 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact165 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact166 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic117 _ _ _ Shared02.fact140 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact167 : SecondCountableTopology (sp1) :=
  propLogic98 _ _ _ Shared03.fact283 fact162 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact168 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic99 _ _ _ Shared02.fact125 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h309 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h304 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact167 fact168 h309
  exact h304
private theorem fact170 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact291 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact171 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic99 _ _ _ Shared03.fact290 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact172 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact173 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact288 fact172 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact174 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact175 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact176 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact177 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact178 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic20 _ _ _ _ fact162 fact177 fact172 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact179 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact313 fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact180 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact281 fact174 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact181 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact284 fact163 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h332 : Nonempty TopologyByExample.DisjointCubes := condition130
  let : Nonempty TopologyByExample.DisjointCubes := h332
  have h331 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h331
private theorem fact183 : ¬(PreconnectedSpace (sp0)) :=
  have _h333 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition182
  have _h334 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition131
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact184 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h337 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition182
  have _h338 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition131
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact185 : LocallyConnectedSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact298 fact136 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact186 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact183 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact187 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact188 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic101 _ _ _ fact187 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact189 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact190 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact191 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic13 _ _ _ fact135 fact190 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact192 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic101 _ _ _ fact191 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact193 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact187 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact194 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic101 _ _ _ fact193 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact195 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact193 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact196 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic101 _ _ _ fact195 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact197 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact198 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact199 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact200 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact201 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact200 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact202 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic32 _ _ _ fact199 fact201 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact203 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic101 _ _ _ fact202 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact204 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ _ fact162 fact154 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact205 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic101 _ _ _ fact204 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact206 : ¬(DiscreteTopology (sp0)) :=
  propLogic101 _ _ _ fact190 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact207 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact208 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic101 _ _ _ fact207 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact209 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact210 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact183 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact211 : ¬(CompactSpace (sp0)) :=
  propLogic101 _ _ _ fact200 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact212 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic101 _ _ _ fact152 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact213 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic101 _ _ _ fact154 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact214 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic99 _ _ _ Shared03.fact307 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact215 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic158 _ _ _ Shared03.fact294 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact216 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact294 fact190 («conditional_rule.sum-discrete-crowded-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact217 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact218 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ _ Shared03.fact309 fact163 Shared03.fact296 fact157 Shared03.fact287 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact219 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact220 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact221 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic119 _ _ _ fact220 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact222 : SecondCountableTopology (sp0) :=
  propLogic98 _ _ _ Shared03.fact308 fact162 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact223 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact224 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic101 _ _ _ fact223 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h413 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h408 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact222 fact224 h413
  exact h408
private theorem fact226 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic99 _ _ _ Shared03.fact292 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact227 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic99 _ _ _ Shared03.fact293 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact228 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact289 fact172 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact229 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact314 fact178 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact230 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact282 fact174 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact231 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic98 _ _ _ Shared03.fact309 fact163 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition232 : Nonempty ℝ := by
  have h428 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition233 : Nonempty (ℝ × ℝ) := by
  have h429 : Nonempty ℝ := condition232
  let : Nonempty ℝ := h429
  have h430 : Nonempty ℝ := condition232
  let : Nonempty ℝ := h430
  have h427 : Nonempty (ℝ × ℝ) := inferInstance
  exact h427
private theorem fact234 : ¬(PreconnectedSpace (sp5)) :=
  have _h431 : Nonempty (ℝ × ℝ) := condition233
  have _h432 : Nonempty TopologyByExample.InfiniteBroom := condition55
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact235 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h435 : Nonempty (ℝ × ℝ) := condition233
  have _h436 : Nonempty TopologyByExample.InfiniteBroom := condition55
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact236 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic33 _ _ _ fact59 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact237 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact238 : ¬(TopologyByExample.HasCountableDispersionSet (sp5)) :=
  propLogic40 _ _ _ Shared01.fact193 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact239 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5)))
private theorem fact240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic33 _ _ _ fact64 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact241 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic33 _ _ _ fact66 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact242 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic33 _ _ _ fact68 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic33 _ _ _ fact73 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact244 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic33 _ _ _ fact77 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact245 : ¬(DiscreteTopology (sp5)) :=
  propLogic33 _ _ _ fact80 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact246 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic33 _ _ _ fact82 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact247 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact248 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact234 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact249 : ¬(CompactSpace (sp5)) :=
  propLogic33 _ _ _ fact86 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact250 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic33 _ _ _ fact88 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact251 : SigmaCompactSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact221 fact90 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact252 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic33 _ _ _ fact96 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact253 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom) :=
  propLogic28 _ _ _ _ fact70 fact121 fact95 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact254 : ¬(TopologyByExample.HasIsolatedPoint (sp5)) :=
  propLogic45 _ _ _ Shared01.fact198 fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact255 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h477 : Nonempty (ℝ × ℝ) := condition233
  have _h478 : Nonempty TopologyByExample.InfiniteBroom := condition55
  propLogic207 _ _ _ Shared01.fact204 fact59 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact257 : SecondCountableTopology (sp5) :=
  propLogic56 _ _ _ Shared01.fact219 fact103 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact258 : T2Space (ℝ × ℝ) :=
  propLogic58 _ _ Shared03.fact220 Shared03.fact220 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact259 : T2Space (sp5) :=
  propLogic56 _ _ _ fact258 fact92 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact260 : TopologyByExample.KCSpace ℝ :=
  propLogic2 _ _ Shared03.fact220 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
private theorem fact261 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
private theorem fact262 : BaireSpace (ℝ × ℝ) :=
  have _h495 : Nonempty ℝ := condition232
  have _h496 : Nonempty ℝ := condition232
  propLogic222 _ _ _ _ _ Shared03.fact238 Shared03.fact241 fact261 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
private theorem fact263 : BaireSpace (sp5) :=
  propLogic56 _ _ _ fact262 fact93 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact264 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic88 _ _ _ _ _ _ fact251 fact257 fact259 fact263 fact250 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp5)))
private theorem fact265 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact256 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact266 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic51 _ _ _ fact110 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact267 : ¬(TopologyByExample.EmbeddableInRealLine (sp5)) :=
  propLogic33 _ _ _ fact112 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := by
  have h507 : (SecondCountableTopology (sp5)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : SecondCountableTopology (sp5) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp5))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp5))
  have h504 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp5)) (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) (SecondCountableTopology (sp5)) fact257 fact267 h507
  exact h504
private theorem fact269 : ¬(TopologyByExample.DimAtMostOneSpace (sp5)) :=
  propLogic40 _ _ _ Shared01.fact184 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact270 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact192 fact124 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact271 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact183 fact125 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact272 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact228 fact126 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact273 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact175 fact75 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact274 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic56 _ _ _ Shared01.fact220 fact102 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition275 : Nonempty (ℕ → Bool) := by
  have h522 : Nonempty (ℕ → Bool) := inferInstance
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nonempty TopologyByExample.CombSpace := by
  have h524 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h523 : Nonempty (ℕ → Bool) := condition275
  let : Nonempty (ℕ → Bool) := h523
  have h525 : Nonempty TopologyByExample.CombSpace := condition276
  let : Nonempty TopologyByExample.CombSpace := h525
  have h521 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h521
private theorem fact278 : ¬(PreconnectedSpace (sp2)) :=
  have _h526 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition277
  have _h527 : Nonempty TopologyByExample.InfiniteBroom := condition55
  propLogic93 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact279 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h530 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition277
  have _h531 : Nonempty TopologyByExample.InfiniteBroom := condition55
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact280 : ¬(LocallyConnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact59 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact281 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact282 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic99 _ _ _ Shared01.fact277 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact283 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact282 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact284 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact64 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact285 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic101 _ _ _ fact66 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact286 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ fact68 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic101 _ _ _ fact73 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic101 _ _ _ fact77 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact289 : ¬(DiscreteTopology (sp2)) :=
  propLogic101 _ _ _ fact80 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact290 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic101 _ _ _ fact82 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact291 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact292 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact278 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact293 : ¬(CompactSpace (sp2)) :=
  propLogic101 _ _ _ fact86 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact294 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic101 _ _ _ fact88 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact295 : SigmaCompactSpace (sp2) :=
  propLogic98 _ _ _ Shared01.fact294 fact90 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic101 _ _ _ fact96 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact297 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic100 _ _ _ Shared01.fact278 fact253 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact298 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h570 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition277
  have _h571 : Nonempty TopologyByExample.InfiniteBroom := condition55
  propLogic201 _ _ _ _ _ Shared01.fact284 fact88 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact299 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact300 : SecondCountableTopology (sp2) :=
  propLogic98 _ _ _ Shared01.fact291 fact103 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact301 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic34 _ _ _ Shared02.fact46 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact302 : T2Space (sp2) :=
  propLogic98 _ _ _ fact301 fact92 («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact303 : BaireSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  have _h584 : Nonempty (ℕ → Bool) := condition275
  have _h585 : Nonempty TopologyByExample.CombSpace := condition276
  propLogic166 _ _ _ _ _ _ _ Shared02.fact4 Shared01.fact33 Shared01.fact44 («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact304 : BaireSpace (sp2) :=
  propLogic98 _ _ _ fact303 fact93 («conditional_rule.sum-baire» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact305 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic88 _ _ _ _ _ _ fact295 fact300 fact302 fact304 fact294 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp2)))
private theorem fact306 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact307 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic119 _ _ _ fact110 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact308 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic101 _ _ _ fact112 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h596 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h593 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact300 fact308 h596
  exact h593
private theorem fact310 : TopologyByExample.DimAtMostOneSpace (sp2) :=
  propLogic98 _ _ _ Shared01.fact263 fact123 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact311 : TopologyByExample.FiniteDimensionalSpace (sp2) :=
  propLogic98 _ _ _ Shared01.fact268 fact124 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact312 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic98 _ _ _ Shared01.fact260 fact125 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact313 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic98 _ _ _ Shared01.fact298 fact126 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact314 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic98 _ _ _ Shared01.fact239 fact75 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact315 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic98 _ _ _ Shared01.fact292 fact102 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact316 : ¬(IndiscreteTopology TopologyByExample.MetricFan) :=
  propLogic5 _ _ Shared02.fact153 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(PreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic103 _ _ _ Shared02.fact159 fact316 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty Circle := by
  have h614 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty TopologyByExample.MetricFan := by
  have h616 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h616
private theorem fact320 : ¬(PreconnectedSpace (sp8)) :=
  have _h615 : Nonempty Circle := condition318
  have _h617 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic101 _ _ _ fact317 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h622 : Nonempty Circle := condition318
  have _h623 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic101 _ _ _ fact321 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(LocallyConnectedSpace (sp8)) :=
  have _h626 : Nonempty Circle := condition318
  have _h627 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic101 _ _ _ Shared02.fact167 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic116 _ _ _ Shared00.fact88 Shared02.fact174 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp8)))
private theorem fact326 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h634 : Nonempty Circle := condition318
  have _h635 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic99 _ _ _ Shared00.fact103 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact327 : ¬(TotallyDisconnectedSpace (sp8)) :=
  have _h638 : Nonempty Circle := condition318
  have _h639 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic99 _ _ _ Shared00.fact102 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(TotallySeparatedSpace (sp8)) :=
  have _h642 : Nonempty Circle := condition318
  have _h643 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic99 _ _ _ Shared00.fact104 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h646 : Nonempty Circle := condition318
  have _h647 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic99 _ _ _ Shared00.fact106 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h650 : Nonempty Circle := condition318
  have _h651 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic99 _ _ _ Shared00.fact100 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : ¬(DiscreteTopology (sp8)) :=
  have _h654 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic39 _ _ Shared02.fact358 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact332 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  have _h657 : Nonempty Circle := condition318
  have _h658 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic117 _ _ _ Shared00.fact98 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact333 : TopologyByExample.HasCountableDispersionSet (sp8) :=
  have _h661 : Nonempty Circle := condition318
  have _h662 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic147 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact341 Shared02.fact158 Shared02.fact177 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(ContractibleSpace (sp8)) :=
  propLogic99 _ _ _ Shared00.fact69 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact335 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic117 _ _ _ Shared00.fact89 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(CompactSpace (sp8)) :=
  have _h669 : Nonempty Circle := condition318
  have _h670 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic101 _ _ _ Shared02.fact153 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact337 : ¬(LocallyCompactSpace (sp8)) :=
  have _h673 : Nonempty Circle := condition318
  have _h674 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic119 _ _ _ Shared02.fact149 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : SigmaCompactSpace (sp8) :=
  propLogic10 _ _ _ Shared02.fact337 Shared02.fact173 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic100 _ _ _ Shared00.fact97 Shared02.fact168 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact340 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic99 _ _ _ Shared02.fact359 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact341 : T2Space (sp8) :=
  propLogic10 _ _ _ Shared02.fact339 Shared02.fact175 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact342 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic120 _ _ _ _ fact341 fact337 fact339 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp8)) (h3 := h3))
private theorem fact343 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact342 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact344 : SecondCountableTopology (sp8) :=
  propLogic10 _ _ _ Shared02.fact346 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic10 _ _ _ Shared02.fact333 Shared02.fact156 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact346 : BaireSpace (sp8) :=
  propLogic2 _ _ fact345 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (sp8)))
private theorem fact347 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic88 _ _ _ _ _ _ fact338 fact344 fact341 fact346 fact337 (fun _ _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact348 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact343 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact349 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h699 : Nonempty Circle := condition318
  have _h700 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic117 _ _ _ Shared00.fact99 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  have _h703 : Nonempty Circle := condition318
  have _h704 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic121 _ _ _ _ _ Shared02.fact331 Shared00.fact92 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact351 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  have _h707 : Nonempty Circle := condition318
  have _h708 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic117 _ _ _ Shared02.fact350 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact352 : RegularSpace (sp8) :=
  propLogic10 _ _ _ Shared02.fact338 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact353 : T1Space (sp8) :=
  propLogic10 _ _ _ Shared02.fact340 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact354 : TopologyByExample.DimAtMostOneSpace (sp8) :=
  propLogic21 _ _ _ _ _ fact338 fact352 fact353 fact333 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp8)))
private theorem fact355 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp8)))
private theorem fact356 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic10 _ _ _ Shared02.fact347 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic10 _ _ _ Shared02.fact330 Shared02.fact155 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : PerfectlyNormalSpace (sp8) :=
  propLogic4 _ _ fact357 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)))
private theorem fact359 : CompletelyNormalSpace (sp8) :=
  propLogic2 _ _ fact358 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp8)))
private theorem fact360 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic20 _ _ _ _ fact344 fact359 fact356 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (sp8)))
private theorem fact361 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic10 _ _ _ Shared02.fact365 Shared02.fact172 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact362 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom) :=
  propLogic54 _ _ _ fact92 fact64 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact363 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom) :=
  propLogic5 _ _ fact362 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact364 : ¬(ContractibleSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact365 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) := TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
private theorem fact366 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact367 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom) :=
  propLogic55 _ _ _ _ _ fact70 fact103 fact93 fact365 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.InfiniteBroom)))
private theorem fact368 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom) :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := by
  have h743 : (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.InfiniteBroom) → (LocallyConnectedSpace TopologyByExample.InfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.InfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.InfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.InfiniteBroom)
  have h742 : ¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.InfiniteBroom) (∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.InfiniteBroom) fact70 fact59 h743
  exact h742
private theorem fact370 : ¬(PreconnectedSpace (sp9)) :=
  have _h745 : Nonempty Circle := condition318
  have _h746 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact371 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h749 : Nonempty Circle := condition318
  have _h750 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact372 : ¬(LocallyConnectedSpace (sp9)) :=
  propLogic101 _ _ _ Shared02.fact167 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact373 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic6 _ _ fact370 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp9)))
private theorem fact374 : T1Space (sp9) :=
  propLogic98 _ _ _ Shared02.fact340 Shared02.fact176 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact375 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic99 _ _ _ Shared00.fact103 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact376 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic0 _ _ _ fact374 fact375 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact377 : ¬(TotallyDisconnectedSpace (sp9)) :=
  propLogic99 _ _ _ Shared00.fact102 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic99 _ _ _ Shared00.fact104 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic99 _ _ _ Shared00.fact106 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact380 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic99 _ _ _ Shared00.fact100 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact381 : ¬(DiscreteTopology (sp9)) :=
  propLogic99 _ _ _ Shared02.fact358 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact382 : ¬(TopologyByExample.PunctiformSpace (sp9)) :=
  propLogic99 _ _ _ Shared00.fact98 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan :=
  propLogic4 _ _ Shared02.fact158 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MetricFan)))
private theorem fact384 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  propLogic98 _ _ _ Shared02.fact341 fact383 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact385 : ¬(ContractibleSpace (sp9)) :=
  propLogic6 _ _ fact371 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp9)))
private theorem fact386 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic5 _ _ fact370 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp9)))
private theorem fact387 : ¬(CompactSpace (sp9)) :=
  propLogic101 _ _ _ Shared02.fact153 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact388 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic101 _ _ _ Shared02.fact149 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact389 : SigmaCompactSpace (sp9) :=
  propLogic98 _ _ _ Shared02.fact337 Shared02.fact173 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact390 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp9)) :=
  propLogic99 _ _ _ Shared00.fact97 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact391 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic102 _ _ _ Shared02.fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition392 : Nontrivial Circle := by
  have h793 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h793
private theorem fact393 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h794 : Nontrivial Circle := condition392
  have _h795 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact68 Shared02.fact177 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact394 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact393 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact395 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic223 _ _ _ _ _ _ _ Shared02.fact346 Shared02.fact171 Shared02.fact154 Shared02.fact163 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact396 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact394 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact397 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic117 _ _ _ Shared00.fact99 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact398 : SecondCountableTopology (sp9) :=
  propLogic98 _ _ _ Shared02.fact346 Shared02.fact171 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact399 : ¬(TopologyByExample.EmbeddableInRealLine (sp9)) :=
  propLogic99 _ _ _ Shared02.fact350 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
  have h810 : (SecondCountableTopology (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp9)) := by
    clear * -
    let X : Type _ := sp9
    intro h1 h2
    let : SecondCountableTopology (sp9) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp9))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp9))
  have h805 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := propLogic25 (TopologyByExample.EmbeddableInRealLine (sp9)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) fact398 fact399 h810
  exact h805
private theorem fact401 : TopologyByExample.DimAtMostOneSpace (sp9) :=
  propLogic98 _ _ _ Shared02.fact342 Shared02.fact162 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact402 : TopologyByExample.FiniteDimensionalSpace (sp9) :=
  propLogic98 _ _ _ Shared02.fact343 Shared02.fact164 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact403 : TopologyByExample.CountableDimensionalSpace (sp9) :=
  propLogic98 _ _ _ Shared02.fact347 Shared02.fact160 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact404 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp9) :=
  propLogic98 _ _ _ Shared02.fact371 Shared02.fact179 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact405 : TopologicalSpace.IsCompletelyMetrizableSpace (sp9) :=
  propLogic98 _ _ _ Shared02.fact333 Shared02.fact156 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact406 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic98 _ _ _ Shared02.fact365 Shared02.fact172 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact407 : ¬(PreconnectedSpace (sp6)) :=
  have _h824 : Nonempty (ℕ → Bool) := condition275
  have _h825 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic40 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact408 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h828 : Nonempty (ℕ → Bool) := condition275
  have _h829 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic40 _ _ _ Shared02.fact15 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact409 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic138 _ _ _ Shared02.fact60 Shared02.fact174 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact410 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact409 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp6)))
private theorem fact411 : T0Space TopologyByExample.MetricFan :=
  propLogic4 _ _ Shared02.fact154 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact412 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic15 _ _ _ Shared02.fact159 fact411 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact413 : TotallySeparatedSpace (sp6) :=
  propLogic34 _ _ _ Shared02.fact66 fact412 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact414 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared02.fact177 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem fact415 : TopologyByExample.PunctiformSpace (sp6) :=
  propLogic34 _ _ _ Shared02.fact54 fact414 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact416 : TopologyByExample.HasCountableDispersionSet (sp6) :=
  have _h846 : Nonempty (ℕ → Bool) := condition275
  have _h847 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic149 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact39 Shared02.fact158 Shared02.fact177 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact417 : ¬(ContractibleSpace (sp6)) :=
  propLogic40 _ _ _ Shared02.fact16 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact418 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic47 _ _ _ Shared02.fact38 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact419 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  propLogic120 _ _ _ _ Shared01.fact320 Shared01.fact322 Shared01.fact338 (fun _ _ h3 ↦ «conditional_rule.homogeneous-t2-not-locally-compact-implies-nowhere-locally-compact» (X := (sp6)) (h3 := h3))
private theorem fact420 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact419 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact421 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact422 : T1Space (sp6) :=
  propLogic34 _ _ _ Shared02.fact24 Shared02.fact176 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h862 : (ZeroDimensionalSpace (sp6)) → (SecondCountableTopology (sp6)) → (T1Space (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp6
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp6) := h1
      let : SecondCountableTopology (sp6) := h2
      let : T1Space (sp6) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)
    have h859 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic12 (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) (T1Space (sp6)) (ZeroDimensionalSpace (sp6)) Shared01.fact329 Shared01.fact318 fact422 h862
    exact h859
private theorem fact424 : TopologyByExample.EmbeddableInRealLine (sp6) :=
  propLogic12 _ _ _ _ Shared01.fact329 Shared01.fact318 fact422 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp6)))
private theorem fact425 : ¬(PreconnectedSpace (sp7)) :=
  have _h866 : Nonempty (ℕ → Bool) := condition275
  have _h867 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic93 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact426 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h870 : Nonempty (ℕ → Bool) := condition275
  have _h871 : Nonempty TopologyByExample.MetricFan := condition319
  propLogic93 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact427 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic40 _ _ _ Shared02.fact44 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact428 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact429 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic5 _ _ fact428 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7)))
private theorem fact430 : TopologyByExample.TotallyPathDisconnectedSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact63 Shared02.fact178 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact431 : TotallyDisconnectedSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact61 Shared02.fact177 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact432 : TotallySeparatedSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact66 fact412 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact433 : ZeroDimensionalSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact18 Shared02.fact159 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact434 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic40 _ _ _ Shared02.fact56 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact435 : ¬(DiscreteTopology (sp7)) :=
  propLogic40 _ _ _ Shared02.fact29 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact436 : TopologyByExample.PunctiformSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact54 fact414 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact437 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic56 _ _ _ Shared02.fact39 fact383 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact438 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact426 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact439 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact440 : ¬(CompactSpace (sp7)) :=
  propLogic33 _ _ _ Shared02.fact153 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact441 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic33 _ _ _ Shared02.fact149 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact442 : SigmaCompactSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact47 Shared02.fact173 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact443 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic40 _ _ _ Shared02.fact48 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact444 : TopologyByExample.HasIsolatedPoint (sp7) :=
  propLogic57 _ _ _ Shared02.fact166 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact445 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic155 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact29 Shared02.fact166 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact446 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact445 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact447 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic173 _ _ _ _ _ _ _ Shared02.fact20 Shared02.fact171 Shared02.fact154 Shared02.fact163 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact448 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact446 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact449 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic47 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact450 : SecondCountableTopology (sp7) :=
  propLogic56 _ _ _ Shared02.fact20 Shared02.fact171 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact451 : T1Space (sp7) :=
  propLogic56 _ _ _ Shared02.fact24 Shared02.fact176 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h924 : (ZeroDimensionalSpace (sp7)) → (SecondCountableTopology (sp7)) → (T1Space (sp7)) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp7
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp7) := h1
      let : SecondCountableTopology (sp7) := h2
      let : T1Space (sp7) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)
    have h919 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic12 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (SecondCountableTopology (sp7)) (T1Space (sp7)) (ZeroDimensionalSpace (sp7)) fact433 fact450 fact451 h924
    exact h919
private theorem fact453 : TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan :=
  propLogic12 _ _ _ _ Shared02.fact159 Shared02.fact171 Shared02.fact176 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.MetricFan)))
private theorem fact454 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic56 _ _ _ Shared02.fact33 fact453 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact455 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact35 Shared02.fact162 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact456 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact36 Shared02.fact164 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact457 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact34 Shared02.fact160 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact458 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact67 Shared02.fact179 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact459 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact3 Shared02.fact156 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact460 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic56 _ _ _ Shared02.fact58 Shared02.fact172 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact461 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ Shared02.fact155 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact462 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic79 _ _ _ _ fact461 Shared02.fact154 Shared02.fact153 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact463 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic5 _ _ Shared02.fact153 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact464 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic224 _ _ _ _ fact462 Shared02.fact154 fact463 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact465 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact321 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact466 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan) :=
  propLogic5 _ _ fact317 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact467 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact468 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact469 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact470 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact468 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h958 : (ZeroDimensionalSpace TopologyByExample.MetricFan) → (SecondCountableTopology TopologyByExample.MetricFan) → (T1Space TopologyByExample.MetricFan) → (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.MetricFan
      intro h1 h2 h3
      let : ZeroDimensionalSpace TopologyByExample.MetricFan := h1
      let : SecondCountableTopology TopologyByExample.MetricFan := h2
      let : T1Space TopologyByExample.MetricFan := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder)
    have h957 : ∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder := propLogic12 (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) (SecondCountableTopology TopologyByExample.MetricFan) (T1Space TopologyByExample.MetricFan) (ZeroDimensionalSpace TopologyByExample.MetricFan) Shared02.fact159 Shared02.fact171 Shared02.fact176 h958
    exact h957
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact2, fact3, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact20, fact22, fact24, fact25, fact34, fact35, fact36, fact44, fact45, fact46, fact48, fact47, fact49, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact53, fact54⟩, realises9⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact57, fact58, fact60, fact61, fact63, fact65, fact67, fact69, fact74, fact78, fact81, fact83, fact62, fact84, fact85, fact87, fact89, fact91, fact97, fact98, fact99, fact100, fact108, fact109, fact111, fact114, fact113, fact115, fact116, fact117, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_false fact74) (dec_false fact78) (dec_false fact81) (dec_false fact83) (dec_false fact62) (dec_false fact84) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_true fact91) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_false fact114) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact128, fact129⟩, realises54⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact132, fact133, fact137, fact138, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact139, fact148, fact149, fact150, fact153, fact155, fact156, fact159, fact160, fact161, fact164, fact165, fact166, fact169, fact168, fact170, fact171, fact173, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact132) (dec_false fact133) (dec_true fact137) (dec_false fact138) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact139) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact169) (dec_false fact168) (dec_false fact170) (dec_false fact171) (dec_true fact173) (dec_true fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact180, fact181⟩, realises58⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact183, fact184, fact185, fact186, fact189, fact192, fact194, fact196, fact203, fact205, fact206, fact208, fact188, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact221, fact225, fact224, fact226, fact227, fact228, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact189) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_false fact188) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact221) (dec_false fact225) (dec_false fact224) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact230, fact231⟩, realises64⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact234, fact235, fact236, fact237, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact238, fact247, fact248, fact249, fact250, fact251, fact252, fact254, fact255, fact256, fact264, fact265, fact266, fact268, fact267, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact238) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact268) (dec_false fact267) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact273, fact274⟩, realises71⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact278, fact279, fact280, fact281, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact282, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact305, fact306, fact307, fact309, fact308, fact310, fact311, fact312, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact282) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact309) (dec_false fact308) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact314, fact315⟩, realises106⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact320, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact342, fact343, fact347, fact348, fact349, fact350, fact351, fact354, fact355, fact356, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact342) (dec_false fact343) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_true fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact345, fact361⟩, realises108⟩
-- 1000000000001000010000000001111: infinite-broom
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (PreconnectedSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TotallySeparatedSpace TopologyByExample.InfiniteBroom)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.InfiniteBroom)) ∧ (¬(DiscreteTopology TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom) ∧ (¬(ContractibleSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom)) ∧ (¬(CompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(LocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (SigmaCompactSpace TopologyByExample.InfiniteBroom) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.InfiniteBroom)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom)) ∧ (¬(∃ o : LinearOrder TopologyByExample.InfiniteBroom, @OrderTopology TopologyByExample.InfiniteBroom _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.InfiniteBroom) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.InfiniteBroom) := ⟨fact70, fact71, fact59, fact362, fact363, fact64, fact66, fact68, fact73, fact77, fact80, fact82, fact122, fact364, fact94, fact86, fact88, fact90, fact96, fact253, fact365, fact366, fact367, fact368, fact110, fact369, fact112, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.InfiniteBroom) = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  Core.mk_realises 2013401089 (dec_true fact70) (dec_false fact71) (dec_false fact59) (dec_false fact362) (dec_false fact363) (dec_false fact64) (dec_false fact66) (dec_false fact68) (dec_false fact73) (dec_false fact77) (dec_false fact80) (dec_false fact82) (dec_true fact122) (dec_false fact364) (dec_false fact94) (dec_false fact86) (dec_false fact88) (dec_true fact90) (dec_false fact96) (dec_false fact253) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact110) (dec_false fact369) (dec_false fact112) (dec_true fact123) (dec_true fact124) (dec_true fact125) (dec_true fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.InfiniteBroom), inferInstance, ⟨fact75, fact102⟩, realises109⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact370, fact371, fact372, fact373, fact376, fact375, fact377, fact378, fact379, fact380, fact381, fact382, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact393, fact394, fact395, fact396, fact397, fact400, fact399, fact401, fact402, fact403, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact376) (dec_false fact375) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_true fact391) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact400) (dec_false fact399) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_true fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact405, fact406⟩, realises133⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact407, fact408, Shared01.fact334, fact409, fact410, Shared01.fact350, Shared01.fact346, fact413, Shared01.fact329, Shared01.fact341, Shared01.fact331, fact415, fact416, fact417, fact418, Shared01.fact309, Shared01.fact322, Shared01.fact315, Shared01.fact338, Shared01.fact333, fact419, fact420, Shared01.fact323, fact421, Shared01.fact340, fact423, fact424, Shared01.fact330, Shared01.fact332, Shared01.fact326, Shared01.fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact407) (dec_false fact408) (dec_false Shared01.fact334) (dec_false fact409) (dec_false fact410) (dec_true Shared01.fact350) (dec_true Shared01.fact346) (dec_true fact413) (dec_true Shared01.fact329) (dec_false Shared01.fact341) (dec_false Shared01.fact331) (dec_true fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false Shared01.fact309) (dec_false Shared01.fact322) (dec_true Shared01.fact315) (dec_false Shared01.fact338) (dec_false Shared01.fact333) (dec_false fact419) (dec_false fact420) (dec_false Shared01.fact323) (dec_false fact421) (dec_false Shared01.fact340) (dec_true fact423) (dec_true fact424) (dec_true Shared01.fact330) (dec_true Shared01.fact332) (dec_true Shared01.fact326) (dec_true Shared01.fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨Shared01.fact304, Shared01.fact343⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact452, fact454, fact455, fact456, fact457, fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact452) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_true fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact459, fact460⟩, realises167⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨fact317, fact321, Shared02.fact167, fact464, fact462, Shared02.fact178, Shared02.fact177, fact412, Shared02.fact159, Shared02.fact154, Shared02.fact163, fact414, fact383, fact465, fact466, Shared02.fact153, Shared02.fact149, Shared02.fact173, Shared02.fact168, Shared02.fact166, fact467, fact468, fact469, fact470, Shared02.fact170, fact471, fact453, Shared02.fact162, Shared02.fact164, Shared02.fact160, Shared02.fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false fact317) (dec_false fact321) (dec_false Shared02.fact167) (dec_false fact464) (dec_false fact462) (dec_true Shared02.fact178) (dec_true Shared02.fact177) (dec_true fact412) (dec_true Shared02.fact159) (dec_true Shared02.fact154) (dec_false Shared02.fact163) (dec_true fact414) (dec_true fact383) (dec_false fact465) (dec_false fact466) (dec_false Shared02.fact153) (dec_false Shared02.fact149) (dec_true Shared02.fact173) (dec_false Shared02.fact168) (dec_true Shared02.fact166) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false Shared02.fact170) (dec_true fact471) (dec_true fact453) (dec_true Shared02.fact162) (dec_true Shared02.fact164) (dec_true Shared02.fact160) (dec_true Shared02.fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared02.fact156, Shared02.fact172⟩, realises168⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
