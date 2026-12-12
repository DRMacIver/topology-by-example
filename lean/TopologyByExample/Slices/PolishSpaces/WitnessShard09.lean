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
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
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
public import TopologyByExample.Spaces.ErdosStars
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
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FixedPlanes
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic3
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
private noncomputable abbrev sp0 := ((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp1 := (TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp2 := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev sp3 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev sp4 := (TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev sp5 := (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit
private noncomputable abbrev sp6 := (ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)
private noncomputable abbrev sp7 := TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)
private noncomputable abbrev sp8 := (ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)
private noncomputable abbrev sp9 := (ℕ → Bool) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp10 := (ℕ → Bool) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp11 := (Circle) × (TopologyByExample.MetricFan)
private noncomputable abbrev sp12 := (Circle) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp13 := (ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))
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
private theorem fact2 : ¬(PreconnectedSpace (sp6)) :=
  have _h3 : Nonempty (ℕ → unitInterval) := condition0
  have _h5 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace (sp6)) :=
  have _h8 : Nonempty (ℕ → unitInterval) := condition0
  have _h9 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact4 : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_locallyConnectedSpace
private theorem fact5 : ¬(LocallyConnectedSpace (sp6)) :=
  propLogic69 _ _ _ fact4 («conditional_rule.sum-locally-connected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact6 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6)))
private theorem fact7 : ¬(TopologyByExample.HasCountableDispersionSet (sp6)) :=
  propLogic59 _ _ _ Shared01.fact157 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact8 : ¬(TopologyByExample.HasDispersionPoint (sp6)) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6)))
private theorem fact9 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact186 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact185 («conditional_rule.sum-totally-disconnected» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact188 («conditional_rule.sum-totally-separated» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact12 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact193 («conditional_rule.sum-zero-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact13 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact175 («conditional_rule.sum-scattered» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact14 : ¬(DiscreteTopology (sp6)) :=
  propLogic59 _ _ _ Shared01.fact155 («conditional_rule.sum-discrete» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact15 : ¬(TopologyByExample.PunctiformSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact173 («conditional_rule.sum-punctiform» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact16 : ¬(ContractibleSpace (sp6)) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6)))
private theorem fact17 : ¬(TopologyByExample.FixedPointProperty (sp6)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6)))
private theorem fact18 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
private theorem fact19 : ¬(CompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact20 : ¬(CompactSpace (sp6)) :=
  propLogic69 _ _ _ fact19 («conditional_rule.sum-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact21 : ¬(LocallyCompactSpace TopologyByExample.InfiniteCage) :=
  propLogic6 _ _ fact18 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InfiniteCage)))
private theorem fact22 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic69 _ _ _ fact21 («conditional_rule.sum-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact23 : SigmaCompactSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.sigmaCompactSpace
private theorem fact24 : SigmaCompactSpace (sp6) :=
  propLogic103 _ _ _ Shared01.fact181 fact23 («conditional_rule.sum-sigma-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact25 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact168 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact26 : PreconnectedSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.preconnectedSpace
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage := TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
private theorem fact28 : TopologicalSpace.MetrizableSpace TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact29 : T2Space TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InfiniteCage)))
private theorem fact30 : T1Space TopologyByExample.InfiniteCage :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InfiniteCage)))
private theorem fact31 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteCage) := TopologyByExample.InfiniteCage.not_fixedPointProperty
private theorem fact32 : ¬(Subsingleton TopologyByExample.InfiniteCage) :=
  have _h58 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic5 _ _ fact31 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.InfiniteCage)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.InfiniteCage) :=
  propLogic33 _ _ _ _ fact26 fact30 fact32 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.InfiniteCage)))
private theorem fact34 : ¬(TopologyByExample.HasIsolatedPoint (sp6)) :=
  propLogic72 _ _ _ Shared01.fact159 fact33 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h63 : Nonempty (ℕ → unitInterval) := condition0
  have _h64 : Nonempty TopologyByExample.InfiniteCage := condition1
  propLogic202 _ _ _ Shared01.fact165 fact4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact37 : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteCage := TopologyByExample.EuclideanEmbeddable.spatial
private theorem fact38 : SecondCountableTopology TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact39 : SecondCountableTopology (sp6) :=
  propLogic103 _ _ _ Shared01.fact178 fact38 («conditional_rule.sum-second-countable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact40 : T2Space (sp6) :=
  propLogic103 _ _ _ Shared01.fact183 fact29 («conditional_rule.sum-t2» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact41 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic115 _ _ _ _ _ fact24 fact39 fact40 fact22 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp6)))
private theorem fact42 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact43 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic64 _ _ _ Shared01.fact174 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact44 : ¬(TopologyByExample.EmbeddableInRealLine (sp6)) :=
  propLogic59 _ _ _ Shared01.fact156 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h83 : (SecondCountableTopology (sp6)) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : SecondCountableTopology (sp6) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp6))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp6))
  have h80 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (SecondCountableTopology (sp6)) fact39 fact44 h83
  exact h80
private theorem fact46 : ¬(TopologyByExample.DimAtMostOneSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact152 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact47 : ¬(TopologyByExample.FiniteDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact151 («conditional_rule.sum-finite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact48 : ¬(TopologyByExample.CountableDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact150 («conditional_rule.sum-countable-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact49 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ Shared01.fact189 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact50 : TopologicalSpace.IsCompletelyMetrizableSpace (sp6) :=
  propLogic103 _ _ _ Shared01.fact138 fact27 («conditional_rule.sum-completely-metrizable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
private theorem fact51 : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteCage :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InfiniteCage)))
private theorem fact52 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic103 _ _ _ Shared01.fact180 fact51 («conditional_rule.sum-separable» (X := (ℕ → unitInterval)) (Y := (TopologyByExample.InfiniteCage)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty TopologyByExample.InfiniteBroom := by
  have h99 : Nonempty TopologyByExample.InfiniteBroom := inferInstance
  exact h99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty TopologyByExample.PolCompactum := by
  have h101 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h101
private theorem fact55 : ¬(PreconnectedSpace (sp4)) :=
  have _h100 : Nonempty TopologyByExample.InfiniteBroom := condition53
  have _h102 : Nonempty TopologyByExample.PolCompactum := condition54
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact56 : ¬(TopologyByExample.PathPreconnectedSpace (sp4)) :=
  have _h105 : Nonempty TopologyByExample.InfiniteBroom := condition53
  have _h106 : Nonempty TopologyByExample.PolCompactum := condition54
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact57 : ¬(LocallyConnectedSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact167 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact58 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4)))
private theorem fact59 : ¬(TopologyByExample.HasCountableDispersionSet (sp4)) :=
  propLogic83 _ _ _ Shared03.fact235 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact60 : ¬(TopologyByExample.HasDispersionPoint (sp4)) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4)))
private theorem fact61 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact171 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact62 : ¬(TotallyDisconnectedSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact177 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact63 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact178 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact64 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact65 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact175 («conditional_rule.sum-scattered» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact66 : ¬(DiscreteTopology (sp4)) :=
  propLogic81 _ _ _ Shared03.fact158 («conditional_rule.sum-discrete» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact67 : ¬(TopologyByExample.PunctiformSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact172 («conditional_rule.sum-punctiform» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact68 : ¬(ContractibleSpace (sp4)) :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4)))
private theorem fact69 : ¬(TopologyByExample.FixedPointProperty (sp4)) :=
  propLogic5 _ _ fact55 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4)))
private theorem fact70 : ¬(CompactSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact145 («conditional_rule.sum-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact71 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact72 : SigmaCompactSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact147 Shared03.fact232 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact73 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic81 _ _ _ Shared03.fact170 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact74 : TopologyByExample.HasIsolatedPoint (sp4) :=
  propLogic105 _ _ _ Shared03.fact236 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h145 : Nonempty TopologyByExample.InfiniteBroom := condition53
  have _h146 : Nonempty TopologyByExample.PolCompactum := condition54
  propLogic213 _ _ _ _ _ Shared03.fact166 Shared03.fact237 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact77 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ Shared03.fact156 Shared03.fact228 («conditional_rule.sum-second-countable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact78 : T2Space (sp4) :=
  propLogic79 _ _ _ Shared03.fact150 Shared03.fact233 («conditional_rule.sum-t2» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact79 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic115 _ _ _ _ _ fact72 fact77 fact78 fact71 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp4)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic6 _ _ fact76 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact81 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic135 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact82 : ¬(TopologyByExample.EmbeddableInRealLine (sp4)) :=
  propLogic81 _ _ _ Shared03.fact159 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := by
  have h163 : (SecondCountableTopology (sp4)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : SecondCountableTopology (sp4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp4))
  have h160 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp4)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (SecondCountableTopology (sp4)) fact77 fact82 h163
  exact h160
private theorem fact84 : ¬(TopologyByExample.DimAtMostOneSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact231 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact85 : ¬(TopologyByExample.FiniteDimensionalSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact230 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact86 : ¬(TopologyByExample.CountableDimensionalSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact226 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact87 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact179 Shared03.fact238 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact88 : TopologicalSpace.IsCompletelyMetrizableSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact142 Shared03.fact224 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
private theorem fact89 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic79 _ _ _ Shared03.fact176 Shared03.fact227 («conditional_rule.sum-separable» (X := (TopologyByExample.InfiniteBroom)) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nonempty TopologyByExample.DisjointCubes := by
  have h177 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h179 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h179
private theorem fact92 : ¬(PreconnectedSpace (sp2)) :=
  have _h178 : Nonempty TopologyByExample.DisjointCubes := condition90
  have _h180 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact93 : ¬(TopologyByExample.PathPreconnectedSpace (sp2)) :=
  have _h183 : Nonempty TopologyByExample.DisjointCubes := condition90
  have _h184 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact94 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact95 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact96 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact97 : LocallyConnectedSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact125 fact96 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact98 : ¬(TopologyByExample.BiconnectedSpace (sp2)) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp2)))
private theorem fact99 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic81 _ _ _ Shared03.fact120 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact100 : ¬(TopologyByExample.HasDispersionPoint (sp2)) :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact101 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact102 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact134 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact103 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact139 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact104 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact141 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact105 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact135 («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact106 : ¬(DiscreteTopology (sp2)) :=
  propLogic81 _ _ _ Shared03.fact118 («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact107 : ¬(TopologyByExample.PunctiformSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact130 («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact108 : ¬(ContractibleSpace (sp2)) :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp2)))
private theorem fact109 : ¬(TopologyByExample.FixedPointProperty (sp2)) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp2)))
private theorem fact110 : ¬(CompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact111 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
private theorem fact112 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact113 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic83 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact114 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem fact115 : ¬(SigmaCompactSpace (sp2)) :=
  propLogic83 _ _ _ fact114 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact116 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact129 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact117 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
private theorem fact118 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic16 _ _ fact117 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact119 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic82 _ _ _ Shared03.fact121 fact118 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h231 : Nonempty TopologyByExample.DisjointCubes := condition90
  have _h232 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic149 _ _ _ _ _ Shared03.fact124 fact112 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact122 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact123 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact124 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic191 _ _ _ _ _ _ _ _ _ _ Shared03.fact136 fact123 Shared03.fact124 fact117 Shared03.fact114 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact125 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact126 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic135 _ _ _ Shared03.fact131 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact127 : SecondCountableTopology (sp2) :=
  propLogic79 _ _ _ Shared03.fact122 fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact128 : ¬(TopologyByExample.EmbeddableInRealLine (sp2)) :=
  propLogic81 _ _ _ Shared03.fact119 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h249 : (SecondCountableTopology (sp2)) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : SecondCountableTopology (sp2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp2))
  have h244 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (SecondCountableTopology (sp2)) fact127 fact128 h249
  exact h244
private theorem fact130 : ¬(TopologyByExample.DimAtMostOneSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact117 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact131 : ¬(TopologyByExample.FiniteDimensionalSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact116 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact132 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
private theorem fact133 : TopologyByExample.CountableDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact115 fact132 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact134 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact135 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact136 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact137 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact138 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic19 _ _ _ _ fact122 fact137 fact132 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact139 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact140 fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact110 fact134 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact141 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic79 _ _ _ Shared03.fact136 fact123 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition142 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := by
  have h272 : Nonempty TopologyByExample.DisjointCubes := condition90
  let : Nonempty TopologyByExample.DisjointCubes := h272
  have h271 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := inferInstance
  exact h271
private theorem fact143 : ¬(PreconnectedSpace (sp0)) :=
  have _h273 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition142
  have _h274 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact144 : ¬(TopologyByExample.PathPreconnectedSpace (sp0)) :=
  have _h277 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition142
  have _h278 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact145 : LocallyConnectedSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact537 fact96 («conditional_rule.sum-locally-connected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact146 : ¬(TopologyByExample.BiconnectedSpace (sp0)) :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp0)))
private theorem fact147 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
private theorem fact148 : ¬(TopologyByExample.HasCountableDispersionSet (sp0)) :=
  propLogic83 _ _ _ fact147 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact149 : ¬(TopologyByExample.HasDispersionPoint (sp0)) :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp0)))
private theorem fact150 : ¬(DiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact111 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact151 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic12 _ _ _ fact95 fact150 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact152 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp0)) :=
  propLogic83 _ _ _ fact151 («conditional_rule.sum-totally-path-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact153 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact154 : ¬(TotallyDisconnectedSpace (sp0)) :=
  propLogic83 _ _ _ fact153 («conditional_rule.sum-totally-disconnected» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact155 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact156 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ fact155 («conditional_rule.sum-totally-separated» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact157 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
private theorem fact158 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic4 _ _ fact157 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact159 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact160 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact161 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic5 _ _ fact160 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact162 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic37 _ _ _ fact159 fact161 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic83 _ _ _ fact162 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact164 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic0 _ _ _ fact122 fact114 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact165 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic83 _ _ _ fact164 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact166 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ fact150 («conditional_rule.sum-discrete» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact167 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact168 : ¬(TopologyByExample.PunctiformSpace (sp0)) :=
  propLogic83 _ _ _ fact167 («conditional_rule.sum-punctiform» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact169 : ¬(ContractibleSpace (sp0)) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp0)))
private theorem fact170 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp0)))
private theorem fact171 : ¬(CompactSpace (sp0)) :=
  propLogic83 _ _ _ fact160 («conditional_rule.sum-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact172 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic83 _ _ _ fact112 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact173 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic83 _ _ _ fact114 («conditional_rule.sum-sigma-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact174 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact541 («conditional_rule.sum-nowhere-locally-compact» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact175 : TopologyByExample.HasIsolatedPoint (sp0) :=
  propLogic189 _ _ _ Shared02.fact530 («conditional_rule.sum-has-isolated-point-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact176 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h339 : Nonempty ((TopologyByExample.DisjointCubes) ⊕ (Bool)) := condition142
  have _h340 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic149 _ _ _ _ _ Shared02.fact534 fact112 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact177 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic191 _ _ _ _ _ _ _ _ _ _ Shared02.fact543 fact123 Shared02.fact534 fact117 Shared02.fact520 («conditional_rule.sum-lc-nlc-symmetry» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact180 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem fact181 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic132 _ _ _ fact180 («conditional_rule.sum-not-rigid-clauses» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact182 : SecondCountableTopology (sp0) :=
  propLogic79 _ _ _ Shared02.fact542 fact122 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact183 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem fact184 : ¬(TopologyByExample.EmbeddableInRealLine (sp0)) :=
  propLogic83 _ _ _ fact183 («conditional_rule.sum-embeddable-in-real-line» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h355 : (SecondCountableTopology (sp0)) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : SecondCountableTopology (sp0) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp0))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp0))
  have h350 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (SecondCountableTopology (sp0)) fact182 fact184 h355
  exact h350
private theorem fact186 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact526 («conditional_rule.sum-dim-at-most-one» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact187 : ¬(TopologyByExample.FiniteDimensionalSpace (sp0)) :=
  propLogic81 _ _ _ Shared02.fact527 («conditional_rule.sum-finite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact188 : TopologyByExample.CountableDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact523 fact132 («conditional_rule.sum-countable-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact189 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact553 fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact190 : TopologicalSpace.IsCompletelyMetrizableSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact515 fact134 («conditional_rule.sum-completely-metrizable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact191 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic79 _ _ _ Shared02.fact543 fact123 («conditional_rule.sum-separable» (X := ((TopologyByExample.DisjointCubes) ⊕ (Bool))) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nonempty ℝ := by
  have h370 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty (ℝ × ℝ) := by
  have h371 : Nonempty ℝ := condition192
  let : Nonempty ℝ := h371
  have h372 : Nonempty ℝ := condition192
  let : Nonempty ℝ := h372
  have h369 : Nonempty (ℝ × ℝ) := inferInstance
  exact h369
private theorem fact194 : ¬(PreconnectedSpace (sp8)) :=
  have _h373 : Nonempty (ℝ × ℝ) := condition193
  have _h374 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact195 : ¬(TopologyByExample.PathPreconnectedSpace (sp8)) :=
  have _h377 : Nonempty (ℝ × ℝ) := condition193
  have _h378 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact196 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact167 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact197 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic6 _ _ fact194 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp8)))
private theorem fact198 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic59 _ _ _ Shared01.fact277 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact199 : ¬(TopologyByExample.HasDispersionPoint (sp8)) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact200 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact171 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact201 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact177 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact202 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact178 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact203 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact174 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact204 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact175 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact205 : ¬(DiscreteTopology (sp8)) :=
  propLogic69 _ _ _ Shared03.fact158 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact206 : ¬(TopologyByExample.PunctiformSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact172 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact207 : ¬(ContractibleSpace (sp8)) :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp8)))
private theorem fact208 : ¬(TopologyByExample.FixedPointProperty (sp8)) :=
  propLogic5 _ _ fact194 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp8)))
private theorem fact209 : ¬(CompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact145 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact210 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact166 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact211 : SigmaCompactSpace (sp8) :=
  propLogic103 _ _ _ Shared01.fact304 Shared03.fact147 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact212 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact170 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact213 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic72 _ _ _ Shared01.fact288 Shared03.fact163 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact214 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h417 : Nonempty (ℝ × ℝ) := condition193
  have _h418 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic202 _ _ _ Shared01.fact291 Shared03.fact167 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact215 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact216 : SecondCountableTopology (sp8) :=
  propLogic103 _ _ _ Shared01.fact299 Shared03.fact156 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact217 : T2Space (ℝ × ℝ) :=
  propLogic96 _ _ Shared02.fact438 Shared02.fact438 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact218 : T2Space (sp8) :=
  propLogic103 _ _ _ fact217 Shared03.fact150 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact219 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic115 _ _ _ _ _ fact211 fact216 fact218 fact210 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp8)))
private theorem fact220 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact221 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic63 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact222 : ¬(TopologyByExample.EmbeddableInRealLine (sp8)) :=
  propLogic69 _ _ _ Shared03.fact159 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h437 : (SecondCountableTopology (sp8)) → (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : SecondCountableTopology (sp8) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp8))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp8))
  have h434 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (SecondCountableTopology (sp8)) fact216 fact222 h437
  exact h434
private theorem fact224 : ¬(TopologyByExample.DimAtMostOneSpace (sp8)) :=
  propLogic59 _ _ _ Shared01.fact275 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact225 : TopologyByExample.FiniteDimensionalSpace (sp8) :=
  propLogic103 _ _ _ Shared01.fact276 Shared03.fact154 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact226 : TopologyByExample.CountableDimensionalSpace (sp8) :=
  propLogic103 _ _ _ Shared01.fact274 Shared03.fact157 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact227 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp8) :=
  propLogic103 _ _ _ Shared01.fact305 Shared03.fact179 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact228 : TopologicalSpace.IsCompletelyMetrizableSpace (sp8) :=
  propLogic103 _ _ _ Shared01.fact271 Shared03.fact142 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact229 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic103 _ _ _ Shared01.fact301 Shared03.fact176 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (ℕ → Bool) := by
  have h452 : Nonempty (ℕ → Bool) := inferInstance
  exact h452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition231 : Nonempty TopologyByExample.CombSpace := by
  have h454 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition232 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := by
  have h453 : Nonempty (ℕ → Bool) := condition230
  let : Nonempty (ℕ → Bool) := h453
  have h455 : Nonempty TopologyByExample.CombSpace := condition231
  let : Nonempty TopologyByExample.CombSpace := h455
  have h451 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := inferInstance
  exact h451
private theorem fact233 : ¬(PreconnectedSpace (sp3)) :=
  have _h456 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition232
  have _h457 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic133 _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact234 : ¬(TopologyByExample.PathPreconnectedSpace (sp3)) :=
  have _h460 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition232
  have _h461 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact235 : ¬(LocallyConnectedSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact167 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact236 : ¬(TopologyByExample.BiconnectedSpace (sp3)) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3)))
private theorem fact237 : ¬(TopologyByExample.HasCountableDispersionSet (sp3)) :=
  propLogic81 _ _ _ Shared03.fact276 («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact238 : ¬(TopologyByExample.HasDispersionPoint (sp3)) :=
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3)))
private theorem fact239 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact171 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact240 : ¬(TotallyDisconnectedSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact177 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact241 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact178 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact174 («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact243 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact175 («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact244 : ¬(DiscreteTopology (sp3)) :=
  propLogic83 _ _ _ Shared03.fact158 («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact245 : ¬(TopologyByExample.PunctiformSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact172 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact246 : ¬(ContractibleSpace (sp3)) :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3)))
private theorem fact247 : ¬(TopologyByExample.FixedPointProperty (sp3)) :=
  propLogic5 _ _ fact233 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3)))
private theorem fact248 : ¬(CompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact145 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact249 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact166 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact250 : SigmaCompactSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact297 Shared03.fact147 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact170 («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact252 : ¬(TopologyByExample.HasIsolatedPoint (sp3)) :=
  propLogic82 _ _ _ Shared03.fact277 Shared03.fact163 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact253 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h500 : Nonempty ((ℕ → Bool) × (TopologyByExample.CombSpace)) := condition232
  have _h501 : Nonempty TopologyByExample.InfiniteBroom := condition53
  propLogic149 _ _ _ _ _ Shared03.fact282 Shared03.fact166 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact254 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact255 : SecondCountableTopology (sp3) :=
  propLogic79 _ _ _ Shared03.fact294 Shared03.fact156 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact256 : T2Space ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic56 _ _ _ Shared02.fact302 Shared03.fact16 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact257 : T2Space (sp3) :=
  propLogic79 _ _ _ fact256 Shared03.fact150 («conditional_rule.sum-t2» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic115 _ _ _ _ _ fact250 fact255 fact257 fact249 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp3)))
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact260 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic132 _ _ _ Shared03.fact173 («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact261 : ¬(TopologyByExample.EmbeddableInRealLine (sp3)) :=
  propLogic83 _ _ _ Shared03.fact159 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h520 : (SecondCountableTopology (sp3)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1 h2
    let : SecondCountableTopology (sp3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3))
  have h517 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) (SecondCountableTopology (sp3)) fact255 fact261 h520
  exact h517
private theorem fact263 : TopologyByExample.DimAtMostOneSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact261 Shared03.fact153 («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact264 : TopologyByExample.FiniteDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact266 Shared03.fact154 («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact265 : TopologyByExample.CountableDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact258 Shared03.fact157 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact266 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact301 Shared03.fact179 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact267 : TopologicalSpace.IsCompletelyMetrizableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact246 Shared03.fact142 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
private theorem fact268 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic79 _ _ _ Shared03.fact295 Shared03.fact176 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))) (Y := (TopologyByExample.InfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty Circle := by
  have h534 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition270 : Nonempty TopologyByExample.MetricFan := by
  have h536 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h536
private theorem fact271 : ¬(PreconnectedSpace (sp11)) :=
  have _h535 : Nonempty Circle := condition269
  have _h537 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic83 _ _ _ Shared03.fact193 («conditional_rule.product-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact272 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan) :=
  propLogic5 _ _ Shared03.fact193 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact273 : ¬(TopologyByExample.PathPreconnectedSpace (sp11)) :=
  have _h542 : Nonempty Circle := condition269
  have _h543 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic83 _ _ _ fact272 («conditional_rule.product-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact274 : ¬(LocallyConnectedSpace (sp11)) :=
  have _h546 : Nonempty Circle := condition269
  have _h547 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic83 _ _ _ Shared03.fact211 («conditional_rule.product-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact275 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic134 _ _ _ Shared02.fact27 Shared03.fact217 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact276 : ¬(TopologyByExample.HasDispersionPoint (sp11)) :=
  propLogic5 _ _ fact275 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp11)))
private theorem fact277 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h554 : Nonempty Circle := condition269
  have _h555 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact278 : ¬(TotallyDisconnectedSpace (sp11)) :=
  have _h558 : Nonempty Circle := condition269
  have _h559 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact279 : ¬(TotallySeparatedSpace (sp11)) :=
  have _h562 : Nonempty Circle := condition269
  have _h563 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h566 : Nonempty Circle := condition269
  have _h567 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact281 : ¬(TopologyByExample.ScatteredSpace (sp11)) :=
  have _h570 : Nonempty Circle := condition269
  have _h571 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.product-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact282 : ¬(DiscreteTopology (sp11)) :=
  have _h574 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic52 _ _ Shared02.fact21 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact283 : ¬(TopologyByExample.PunctiformSpace (sp11)) :=
  have _h577 : Nonempty Circle := condition269
  have _h578 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic135 _ _ _ Shared02.fact38 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact284 : TopologyByExample.HasCountableDispersionSet (sp11) :=
  have _h581 : Nonempty Circle := condition269
  have _h582 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic155 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared02.fact29 Shared03.fact183 Shared03.fact218 («conditional_rule.product-cds-polish-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact285 : ¬(ContractibleSpace (sp11)) :=
  propLogic81 _ _ _ Shared02.fact9 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact286 : ¬(TopologyByExample.FixedPointProperty (sp11)) :=
  propLogic135 _ _ _ Shared02.fact28 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact287 : ¬(CompactSpace (sp11)) :=
  have _h589 : Nonempty Circle := condition269
  have _h590 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic83 _ _ _ Shared03.fact186 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact288 : ¬(LocallyCompactSpace (sp11)) :=
  have _h593 : Nonempty Circle := condition269
  have _h594 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic132 _ _ _ Shared03.fact180 («conditional_rule.product-locally-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact289 : SigmaCompactSpace (sp11) :=
  propLogic9 _ _ _ Shared02.fact41 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact290 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp11)) :=
  propLogic82 _ _ _ Shared02.fact37 Shared03.fact212 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact291 : ¬(TopologyByExample.HasIsolatedPoint (sp11)) :=
  propLogic81 _ _ _ Shared02.fact31 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact292 : ¬(WeaklyLocallyCompactSpace (sp11)) :=
  have _h604 : Nonempty Circle := condition269
  have _h605 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic83 _ _ _ Shared03.fact185 («conditional_rule.product-weakly-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact293 : ¬(TopologyByExample.HomogeneousSpace (sp11)) :=
  propLogic136 _ _ _ fact292 fact290 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp11)) (h2 := h2))
private theorem fact294 : ¬(TopologyByExample.BihomogeneousSpace (sp11)) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp11)))
private theorem fact295 : SecondCountableTopology (sp11) :=
  propLogic9 _ _ _ Shared02.fact15 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact296 : T2Space (sp11) :=
  propLogic9 _ _ _ Shared02.fact35 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact297 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp11)) :=
  propLogic115 _ _ _ _ _ fact289 fact295 fact296 fact288 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (sp11)))
private theorem fact298 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp11)) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp11)))
private theorem fact299 : ¬(TopologyByExample.RigidSpace (sp11)) :=
  have _h619 : Nonempty Circle := condition269
  have _h620 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact300 : ¬(∃ o : LinearOrder (sp11), @OrderTopology (sp11) _ o.toPreorder) :=
  have _h623 : Nonempty Circle := condition269
  have _h624 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic137 _ _ _ _ _ Shared02.fact3 Shared02.fact20 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact301 : ¬(TopologyByExample.EmbeddableInRealLine (sp11)) :=
  have _h627 : Nonempty Circle := condition269
  have _h628 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic135 _ _ _ Shared02.fact22 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact302 : RegularSpace (sp11) :=
  propLogic9 _ _ _ Shared02.fact16 Shared03.fact213 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact303 : T1Space (sp11) :=
  propLogic9 _ _ _ Shared02.fact42 Shared03.fact203 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact304 : TopologyByExample.DimAtMostOneSpace (sp11) :=
  propLogic85 _ _ _ _ _ fact289 fact302 fact303 fact284 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (sp11)))
private theorem fact305 : TopologyByExample.FiniteDimensionalSpace (sp11) :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (sp11)))
private theorem fact306 : TopologyByExample.CountableDimensionalSpace (sp11) :=
  propLogic9 _ _ _ Shared02.fact17 Shared03.fact194 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact307 : NormalSpace (sp11) :=
  propLogic272 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact3 Shared02.fact16 Shared02.fact15 Shared03.fact197 Shared03.fact196 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact308 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp11) :=
  propLogic31 _ _ _ fact307 fact305 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp11)))
private theorem fact309 : TopologicalSpace.IsCompletelyMetrizableSpace (sp11) :=
  propLogic9 _ _ _ Shared02.fact6 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact310 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic9 _ _ _ Shared02.fact14 Shared03.fact215 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact311 : ¬(PreconnectedSpace (sp12)) :=
  have _h649 : Nonempty Circle := condition269
  have _h650 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact312 : ¬(TopologyByExample.PathPreconnectedSpace (sp12)) :=
  have _h653 : Nonempty Circle := condition269
  have _h654 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact313 : ¬(LocallyConnectedSpace (sp12)) :=
  propLogic83 _ _ _ Shared03.fact211 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact314 : ¬(TopologyByExample.BiconnectedSpace (sp12)) :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp12)))
private theorem fact315 : T1Space (sp12) :=
  propLogic79 _ _ _ Shared02.fact42 Shared03.fact203 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact316 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact44 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact317 : ¬(TopologyByExample.HasDispersionPoint (sp12)) :=
  propLogic0 _ _ _ fact315 fact316 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp12)))
private theorem fact318 : ¬(TotallyDisconnectedSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact43 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact319 : ¬(TotallySeparatedSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact45 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact322 : ¬(DiscreteTopology (sp12)) :=
  propLogic81 _ _ _ Shared02.fact21 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact323 : ¬(TopologyByExample.PunctiformSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact38 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact324 : TopologyByExample.HasCountableDispersionSet (sp12) :=
  propLogic79 _ _ _ Shared02.fact29 Shared03.fact207 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact325 : ¬(ContractibleSpace (sp12)) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp12)))
private theorem fact326 : ¬(TopologyByExample.FixedPointProperty (sp12)) :=
  propLogic5 _ _ fact311 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp12)))
private theorem fact327 : ¬(CompactSpace (sp12)) :=
  propLogic83 _ _ _ Shared03.fact186 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact328 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic83 _ _ _ Shared03.fact180 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact329 : SigmaCompactSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact41 Shared03.fact216 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact330 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp12)) :=
  propLogic81 _ _ _ Shared02.fact37 («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact331 : TopologyByExample.HasIsolatedPoint (sp12) :=
  propLogic105 _ _ _ Shared03.fact208 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition332 : Nontrivial Circle := by
  have h695 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h695
private theorem fact333 : ¬(TopologyByExample.HomogeneousSpace (sp12)) :=
  have _h696 : Nontrivial Circle := condition332
  have _h697 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic152 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact8 Shared03.fact218 («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace (sp12)) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp12)))
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp12)) :=
  propLogic212 _ _ _ _ _ _ _ Shared02.fact15 Shared03.fact201 Shared03.fact187 Shared03.fact199 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact336 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp12)) :=
  propLogic6 _ _ fact334 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp12)))
private theorem fact337 : ¬(TopologyByExample.RigidSpace (sp12)) :=
  propLogic135 _ _ _ Shared02.fact39 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact338 : SecondCountableTopology (sp12) :=
  propLogic79 _ _ _ Shared02.fact15 Shared03.fact201 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact339 : ¬(TopologyByExample.EmbeddableInRealLine (sp12)) :=
  propLogic81 _ _ _ Shared02.fact22 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := by
  have h712 : (SecondCountableTopology (sp12)) → (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp12)) := by
    clear * -
    let X : Type _ := sp12
    intro h1 h2
    let : SecondCountableTopology (sp12) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp12))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp12))
  have h707 : ¬(∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp12)) (∃ o : LinearOrder (sp12), @OrderTopology (sp12) _ o.toPreorder) (SecondCountableTopology (sp12)) fact338 fact339 h712
  exact h707
private theorem fact341 : TopologyByExample.DimAtMostOneSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact11 Shared03.fact198 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact342 : TopologyByExample.FiniteDimensionalSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact12 Shared03.fact205 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact343 : TopologyByExample.CountableDimensionalSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact17 Shared03.fact194 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact344 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact46 Shared03.fact220 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact345 : TopologicalSpace.IsCompletelyMetrizableSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact6 Shared03.fact189 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact346 : TopologicalSpace.SeparableSpace (sp12) :=
  propLogic79 _ _ _ Shared02.fact14 Shared03.fact215 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.MetricFan)))
private theorem fact347 : ¬(PreconnectedSpace (sp9)) :=
  have _h726 : Nonempty (ℕ → Bool) := condition230
  have _h727 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic59 _ _ _ Shared00.fact74 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact348 : ¬(TopologyByExample.PathPreconnectedSpace (sp9)) :=
  have _h730 : Nonempty (ℕ → Bool) := condition230
  have _h731 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic59 _ _ _ Shared00.fact106 («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact349 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic150 _ _ _ Shared00.fact125 Shared03.fact217 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact350 : ¬(TopologyByExample.HasDispersionPoint (sp9)) :=
  propLogic5 _ _ fact349 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp9)))
private theorem fact351 : T0Space TopologyByExample.MetricFan :=
  propLogic4 _ _ Shared03.fact187 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact352 : TotallySeparatedSpace TopologyByExample.MetricFan :=
  propLogic14 _ _ _ Shared03.fact191 fact351 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MetricFan)))
private theorem fact353 : TotallySeparatedSpace (sp9) :=
  propLogic56 _ _ _ Shared00.fact137 fact352 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact354 : TopologyByExample.PunctiformSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ Shared03.fact218 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.MetricFan)))
private theorem fact355 : TopologyByExample.PunctiformSpace (sp9) :=
  propLogic56 _ _ _ Shared00.fact111 fact354 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact356 : TopologyByExample.HasCountableDispersionSet (sp9) :=
  have _h748 : Nonempty (ℕ → Bool) := condition230
  have _h749 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic100 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact384 Shared03.fact183 Shared03.fact218 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact357 : ¬(ContractibleSpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact77 («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact358 : ¬(TopologyByExample.FixedPointProperty (sp9)) :=
  propLogic64 _ _ _ Shared00.fact87 («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact359 : ¬(WeaklyLocallyCompactSpace (sp9)) :=
  have _h757 : Nonempty (ℕ → Bool) := condition230
  have _h758 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic69 _ _ _ Shared03.fact185 («conditional_rule.product-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact360 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic136 _ _ _ fact359 Shared02.fact344 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (sp9)) (h2 := h2))
private theorem fact361 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact362 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic6 _ _ fact361 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact363 : T1Space (sp9) :=
  propLogic56 _ _ _ Shared03.fact270 Shared03.fact203 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h768 : (ZeroDimensionalSpace (sp9)) → (SecondCountableTopology (sp9)) → (T1Space (sp9)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp9
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp9) := h1
      let : SecondCountableTopology (sp9) := h2
      let : T1Space (sp9) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)
    have h765 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic11 (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (SecondCountableTopology (sp9)) (T1Space (sp9)) (ZeroDimensionalSpace (sp9)) Shared02.fact318 Shared02.fact299 fact363 h768
    exact h765
private theorem fact365 : TopologyByExample.EmbeddableInRealLine (sp9) :=
  propLogic11 _ _ _ _ Shared02.fact318 Shared02.fact299 fact363 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp9)))
private theorem fact366 : ¬(PreconnectedSpace (sp10)) :=
  have _h772 : Nonempty (ℕ → Bool) := condition230
  have _h773 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact367 : ¬(TopologyByExample.PathPreconnectedSpace (sp10)) :=
  have _h776 : Nonempty (ℕ → Bool) := condition230
  have _h777 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact368 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact369 : ¬(TopologyByExample.BiconnectedSpace (sp10)) :=
  propLogic6 _ _ fact366 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp10)))
private theorem fact370 : ¬(TopologyByExample.HasDispersionPoint (sp10)) :=
  propLogic5 _ _ fact369 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp10)))
private theorem fact371 : TopologyByExample.TotallyPathDisconnectedSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact434 Shared03.fact219 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact372 : TotallyDisconnectedSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact250 Shared03.fact218 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact373 : TotallySeparatedSpace (sp10) :=
  propLogic103 _ _ _ Shared00.fact137 fact352 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact374 : ZeroDimensionalSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact260 Shared03.fact191 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact375 : ¬(TopologyByExample.ScatteredSpace (sp10)) :=
  propLogic59 _ _ _ Shared03.fact292 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact376 : ¬(DiscreteTopology (sp10)) :=
  propLogic59 _ _ _ Shared03.fact263 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact377 : TopologyByExample.PunctiformSpace (sp10) :=
  propLogic103 _ _ _ Shared00.fact111 fact354 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact378 : TopologyByExample.HasCountableDispersionSet (sp10) :=
  propLogic103 _ _ _ Shared03.fact384 Shared03.fact207 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact379 : ¬(ContractibleSpace (sp10)) :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp10)))
private theorem fact380 : ¬(TopologyByExample.FixedPointProperty (sp10)) :=
  propLogic5 _ _ fact366 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp10)))
private theorem fact381 : ¬(CompactSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact186 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact382 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic69 _ _ _ Shared03.fact180 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact383 : SigmaCompactSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact296 Shared03.fact216 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact384 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp10)) :=
  propLogic59 _ _ _ Shared03.fact405 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact385 : TopologyByExample.HasIsolatedPoint (sp10) :=
  propLogic104 _ _ _ Shared03.fact208 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact386 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h816 : Nonempty (ℕ → Bool) := condition230
  have _h817 : Nonempty TopologyByExample.MetricFan := condition270
  propLogic224 _ _ _ _ _ Shared03.fact281 Shared03.fact180 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact387 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic6 _ _ fact386 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact388 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic161 _ _ _ _ _ _ _ Shared03.fact289 Shared03.fact201 Shared03.fact187 Shared03.fact199 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact389 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact390 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic64 _ _ _ Shared02.fact345 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact391 : SecondCountableTopology (sp10) :=
  propLogic103 _ _ _ Shared03.fact289 Shared03.fact201 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact392 : T1Space (sp10) :=
  propLogic103 _ _ _ Shared03.fact270 Shared03.fact203 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h832 : (ZeroDimensionalSpace (sp10)) → (SecondCountableTopology (sp10)) → (T1Space (sp10)) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp10
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp10) := h1
      let : SecondCountableTopology (sp10) := h2
      let : T1Space (sp10) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)
    have h827 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := propLogic11 (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (SecondCountableTopology (sp10)) (T1Space (sp10)) (ZeroDimensionalSpace (sp10)) fact374 fact391 fact392 h832
    exact h827
private theorem fact394 : TopologyByExample.EmbeddableInRealLine (sp10) :=
  propLogic103 _ _ _ Shared03.fact256 Shared03.fact204 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact395 : TopologyByExample.DimAtMostOneSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact374 Shared03.fact198 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact396 : TopologyByExample.FiniteDimensionalSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact380 Shared03.fact205 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact397 : TopologyByExample.CountableDimensionalSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact257 Shared03.fact194 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact398 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact417 Shared03.fact220 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact399 : TopologicalSpace.IsCompletelyMetrizableSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact245 Shared03.fact189 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact400 : TopologicalSpace.SeparableSpace (sp10) :=
  propLogic103 _ _ _ Shared03.fact253 Shared03.fact215 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
private theorem fact401 : ParacompactSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ Shared03.fact188 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.MetricFan)))
private theorem fact402 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan) :=
  propLogic241 _ _ _ _ fact401 Shared03.fact187 Shared03.fact186 (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact403 : ¬(Finite TopologyByExample.MetricFan) :=
  propLogic5 _ _ Shared03.fact186 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact404 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan) :=
  propLogic273 _ _ _ _ fact402 Shared03.fact187 fact403 (fun _ h2 _ ↦ «conditional_rule.biconnected-not-dispersion-scattered-implies-finite» (X := (TopologyByExample.MetricFan)) (h2 := h2))
private theorem fact405 : ¬(ContractibleSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact272 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.MetricFan)))
private theorem fact406 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_homogeneous
private theorem fact407 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact408 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
private theorem fact409 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact407 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.MetricFan)))
private theorem fact410 : PreconnectedSpace Unit :=
  propLogic2 _ _ Shared00.fact263 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact411 : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact412 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic4 _ _ fact411 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact413 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic2 _ _ Shared00.fact266 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition414 : Nonempty Unit := by
  have h868 : Nonempty Unit := inferInstance
  exact h868
private theorem fact415 : TopologyByExample.HasDispersionPoint Unit :=
  have _h869 : Nonempty Unit := condition414
  propLogic2 _ _ Shared00.fact266 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact416 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic28 _ _ _ fact413 Shared00.fact279 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Unit)))
private theorem fact417 : ZeroDimensionalSpace Unit :=
  propLogic4 _ _ Shared00.fact267 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact418 : T0Space Unit :=
  propLogic4 _ _ Shared00.fact282 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
private theorem fact419 : TotallySeparatedSpace Unit :=
  propLogic14 _ _ _ fact417 fact418 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem fact420 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact421 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic4 _ _ fact420 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact422 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h884 : (DiscreteTopology Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : DiscreteTopology Unit := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h883 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic4 (DiscreteTopology Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) Shared00.fact267 h884
    exact h883
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition424 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := by
  have h888 : Nonempty (ℕ → Bool) := condition230
  let : Nonempty (ℕ → Bool) := h888
  have h887 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := inferInstance
  exact h887
private theorem fact425 : ¬(PreconnectedSpace (sp13)) :=
  have _h886 : Nonempty ℝ := condition192
  have _h889 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition424
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact426 : ¬(TopologyByExample.PathPreconnectedSpace (sp13)) :=
  have _h892 : Nonempty ℝ := condition192
  have _h893 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition424
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact427 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Unit))) :=
  propLogic59 _ _ _ Shared03.fact284 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact428 : ¬(LocallyConnectedSpace (sp13)) :=
  propLogic183 _ _ _ fact427 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact429 : ¬(TopologyByExample.BiconnectedSpace (sp13)) :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp13)))
private theorem fact430 : T1Space ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact270 Shared00.fact288 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact431 : T1Space (sp13) :=
  propLogic181 _ _ _ Shared02.fact439 fact430 («conditional_rule.sum-t1» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact432 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact441 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact433 : ¬(TopologyByExample.HasDispersionPoint (sp13)) :=
  propLogic0 _ _ _ fact431 fact432 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp13)))
private theorem fact434 : ¬(TotallyDisconnectedSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact440 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact435 : ¬(TotallySeparatedSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact442 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact444 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact437 : ¬(TopologyByExample.ScatteredSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact432 («conditional_rule.sum-scattered» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact438 : ¬(DiscreteTopology (sp13)) :=
  propLogic182 _ _ _ Shared02.fact419 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact439 : ¬(TopologyByExample.PunctiformSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact429 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact440 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact384 Shared00.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact441 : TopologyByExample.HasCountableDispersionSet (sp13) :=
  propLogic181 _ _ _ Shared02.fact421 fact440 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact442 : ¬(ContractibleSpace (sp13)) :=
  propLogic6 _ _ fact426 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp13)))
private theorem fact443 : ¬(TopologyByExample.FixedPointProperty (sp13)) :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp13)))
private theorem fact444 : ¬(CompactSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact404 («conditional_rule.sum-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact445 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact281 Shared00.fact277 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact446 : LocallyCompactSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact425 fact445 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact447 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact296 Shared00.fact287 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact448 : SigmaCompactSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact436 fact447 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact449 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp13)) :=
  propLogic182 _ _ _ Shared02.fact428 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact450 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic104 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact451 : TopologyByExample.HasIsolatedPoint (sp13) :=
  propLogic184 _ _ _ fact450 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact452 : ¬(TopologyByExample.HomogeneousSpace (sp13)) :=
  have _h946 : Nonempty ℝ := condition192
  have _h947 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition424
  propLogic202 _ _ _ Shared02.fact427 fact427 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact453 : ¬(TopologyByExample.BihomogeneousSpace (sp13)) :=
  propLogic6 _ _ fact452 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp13)))
private theorem fact454 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic56 _ _ _ Shared03.fact368 Shared00.fact269 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact455 : TopologyByExample.CountableDenseHomogeneousSpace (sp13) :=
  propLogic14 _ _ _ Shared02.fact411 fact454 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact456 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp13)) :=
  propLogic6 _ _ fact453 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp13)))
private theorem fact457 : ¬(TopologyByExample.RigidSpace (sp13)) :=
  propLogic211 _ _ _ Shared02.fact431 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact458 : CompactSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact241 Shared00.fact265 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact459 : ¬(∃ o : LinearOrder (sp13), @OrderTopology (sp13) _ o.toPreorder) :=
  have _h962 : Nonempty ((ℕ → Bool) ⊕ (Unit)) := condition424
  propLogic188 _ _ _ _ _ Shared02.fact410 Shared02.fact422 fact458 Shared02.fact404 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact460 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact256 Shared00.fact264 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact461 : TopologyByExample.EmbeddableInRealLine (sp13) :=
  propLogic181 _ _ _ Shared02.fact412 fact460 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact462 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact374 Shared00.fact272 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact463 : TopologyByExample.DimAtMostOneSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact415 fact462 («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact464 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact380 Shared00.fact273 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact465 : TopologyByExample.FiniteDimensionalSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact420 fact464 («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact466 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact257 Shared00.fact270 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact467 : TopologyByExample.CountableDimensionalSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact413 fact466 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact468 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact417 Shared00.fact290 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact469 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact443 fact468 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact470 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact245 Shared00.fact268 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact471 : TopologicalSpace.IsCompletelyMetrizableSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact405 fact470 («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
private theorem fact472 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Unit)) :=
  propLogic103 _ _ _ Shared03.fact253 Shared00.fact286 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Unit)))
private theorem fact473 : TopologicalSpace.SeparableSpace (sp13) :=
  propLogic181 _ _ _ Shared02.fact434 fact472 («conditional_rule.sum-separable» (X := (ℝ)) (Y := ((ℕ → Bool) ⊕ (Unit))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition474 : Nonempty TopologyByExample.PolishInterlace.Space := by
  have h993 : Nonempty TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.nonempty
  exact h993
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition475 : Nonempty (ℕ → ℕ) := by
  have h995 : Nonempty (ℕ → ℕ) := inferInstance
  exact h995
private theorem fact476 : ¬(PreconnectedSpace (sp7)) :=
  have _h994 : Nonempty TopologyByExample.PolishInterlace.Space := condition474
  have _h996 : Nonempty (ℕ → ℕ) := condition475
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact477 : ¬(TopologyByExample.PathPreconnectedSpace (sp7)) :=
  have _h999 : Nonempty TopologyByExample.PolishInterlace.Space := condition474
  have _h1000 : Nonempty (ℕ → ℕ) := condition475
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact478 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic274 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact479 : ¬(TopologyByExample.BiconnectedSpace (sp7)) :=
  propLogic6 _ _ fact476 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7)))
private theorem fact480 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.completelyMetrizable
private theorem fact481 : TopologicalSpace.MetrizableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact480 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact482 : T2Space TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact483 : T1Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact482 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact484 : T1Space (sp7) :=
  propLogic275 _ _ _ fact483 Shared02.fact266 («conditional_rule.sum-t1» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact485 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.embeddableInRealLine
private theorem fact486 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_totallyDisconnected
private theorem fact487 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic37 _ _ _ fact485 fact486 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact488 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic167 _ _ _ fact487 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact489 : ¬(TopologyByExample.HasDispersionPoint (sp7)) :=
  propLogic0 _ _ _ fact484 fact488 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact490 : ¬(TotallyDisconnectedSpace (sp7)) :=
  propLogic167 _ _ _ fact486 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact491 : ¬(TotallySeparatedSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic5 _ _ fact486 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact492 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic167 _ _ _ fact491 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact493 : T0Space TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact483 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact494 : ¬(ZeroDimensionalSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic35 _ _ _ fact493 fact491 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic167 _ _ _ fact494 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact496 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic274 _ _ _ Shared00.fact50 («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact497 : ¬(DiscreteTopology (sp7)) :=
  propLogic274 _ _ _ Shared00.fact27 («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact498 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PolishInterlace.Space) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact499 : ¬(TopologyByExample.PunctiformSpace (sp7)) :=
  propLogic167 _ _ _ fact498 («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact500 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact485 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact501 : TopologyByExample.HasCountableDispersionSet (sp7) :=
  propLogic275 _ _ _ fact500 Shared00.fact40 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact502 : ¬(ContractibleSpace (sp7)) :=
  propLogic6 _ _ fact477 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7)))
private theorem fact503 : ¬(TopologyByExample.FixedPointProperty (sp7)) :=
  propLogic5 _ _ fact476 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7)))
private theorem fact504 : ¬(CompactSpace (sp7)) :=
  propLogic274 _ _ _ Shared00.fact3 («conditional_rule.sum-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact505 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic274 _ _ _ Shared00.fact44 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact506 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic274 _ _ _ Shared00.fact54 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact507 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_nowhereLocallyCompact
private theorem fact508 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7)) :=
  propLogic167 _ _ _ fact507 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact509 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishInterlace.Space) := TopologyByExample.PolishInterlace.not_hasIsolatedPoint
private theorem fact510 : ¬(TopologyByExample.HasIsolatedPoint (sp7)) :=
  propLogic170 _ _ _ fact509 Shared02.fact256 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact511 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h1059 : Nonempty TopologyByExample.PolishInterlace.Space := condition474
  have _h1060 : Nonempty (ℕ → ℕ) := condition475
  propLogic190 _ _ _ _ _ fact486 Shared02.fact269 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact512 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic6 _ _ fact511 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact513 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7) :=
  propLogic275 _ _ _ fact480 Shared02.fact233 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact514 : TopologyByExample.EmbeddableInRealLine (sp7) :=
  propLogic275 _ _ _ fact485 Shared00.fact31 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact515 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_baire
private theorem fact516 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic276 _ _ _ _ _ fact513 fact514 fact505 fact515 (fun _ _ _ h4 ↦ «conditional_rule.not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable» (X := (sp7)) (h4 := h4))
private theorem fact517 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic6 _ _ fact512 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact518 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic177 _ _ _ Shared00.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact519 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact520 : TopologyByExample.DimAtMostOneSpace (sp7) :=
  propLogic275 _ _ _ fact519 Shared00.fact26 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact521 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact519 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact522 : TopologyByExample.FiniteDimensionalSpace (sp7) :=
  propLogic275 _ _ _ fact521 Shared00.fact32 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact523 : TopologyByExample.CountableDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact524 : TopologyByExample.CountableDimensionalSpace (sp7) :=
  propLogic275 _ _ _ fact523 Shared00.fact21 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact525 : ParacompactSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact526 : NormalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic9 _ _ _ fact525 fact482 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact527 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolishInterlace.Space :=
  propLogic31 _ _ _ fact526 fact521 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact528 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7) :=
  propLogic275 _ _ _ fact527 Shared00.fact60 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact529 : SecondCountableTopology TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact485 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact530 : TopologicalSpace.SeparableSpace TopologyByExample.PolishInterlace.Space :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolishInterlace.Space)))
private theorem fact531 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic275 _ _ _ fact530 Shared02.fact264 («conditional_rule.sum-separable» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition532 : Nonempty (sp7) := by
  have h1102 : Nonempty TopologyByExample.PolishInterlace.Space := condition474
  let : Nonempty TopologyByExample.PolishInterlace.Space := h1102
  have h1101 : Nonempty (sp7) := inferInstance
  exact h1101
private theorem fact533 : ¬(PreconnectedSpace (sp5)) :=
  have _h1103 : Nonempty (sp7) := condition532
  have _h1104 : Nonempty Unit := condition414
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (sp7)) (Y := (Unit)))
private theorem fact534 : ¬(TopologyByExample.PathPreconnectedSpace (sp5)) :=
  have _h1107 : Nonempty (sp7) := condition532
  have _h1108 : Nonempty Unit := condition414
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (sp7)) (Y := (Unit)))
private theorem fact535 : ¬(LocallyConnectedSpace (sp5)) :=
  propLogic81 _ _ _ fact478 («conditional_rule.sum-locally-connected» (X := (sp7)) (Y := (Unit)))
private theorem fact536 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic6 _ _ fact533 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5)))
private theorem fact537 : T1Space (sp5) :=
  propLogic79 _ _ _ fact484 Shared00.fact288 («conditional_rule.sum-t1» (X := (sp7)) (Y := (Unit)))
private theorem fact538 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  propLogic81 _ _ _ fact488 («conditional_rule.sum-totally-path-disconnected» (X := (sp7)) (Y := (Unit)))
private theorem fact539 : ¬(TopologyByExample.HasDispersionPoint (sp5)) :=
  propLogic0 _ _ _ fact537 fact538 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp5)))
private theorem fact540 : ¬(TotallyDisconnectedSpace (sp5)) :=
  propLogic81 _ _ _ fact490 («conditional_rule.sum-totally-disconnected» (X := (sp7)) (Y := (Unit)))
private theorem fact541 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic81 _ _ _ fact492 («conditional_rule.sum-totally-separated» (X := (sp7)) (Y := (Unit)))
private theorem fact542 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic81 _ _ _ fact495 («conditional_rule.sum-zero-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact543 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic81 _ _ _ fact496 («conditional_rule.sum-scattered» (X := (sp7)) (Y := (Unit)))
private theorem fact544 : ¬(DiscreteTopology (sp5)) :=
  propLogic81 _ _ _ fact497 («conditional_rule.sum-discrete» (X := (sp7)) (Y := (Unit)))
private theorem fact545 : ¬(TopologyByExample.PunctiformSpace (sp5)) :=
  propLogic81 _ _ _ fact499 («conditional_rule.sum-punctiform» (X := (sp7)) (Y := (Unit)))
private theorem fact546 : TopologyByExample.HasCountableDispersionSet (sp5) :=
  propLogic79 _ _ _ fact501 Shared00.fact274 («conditional_rule.sum-has-countable-dispersion-set» (X := (sp7)) (Y := (Unit)))
private theorem fact547 : ¬(ContractibleSpace (sp5)) :=
  propLogic6 _ _ fact534 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5)))
private theorem fact548 : ¬(TopologyByExample.FixedPointProperty (sp5)) :=
  propLogic5 _ _ fact533 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5)))
private theorem fact549 : ¬(CompactSpace (sp5)) :=
  propLogic81 _ _ _ fact504 («conditional_rule.sum-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact550 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic81 _ _ _ fact505 («conditional_rule.sum-locally-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact551 : ¬(SigmaCompactSpace (sp5)) :=
  propLogic81 _ _ _ fact506 («conditional_rule.sum-sigma-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact552 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5)) :=
  propLogic81 _ _ _ fact508 («conditional_rule.sum-nowhere-locally-compact» (X := (sp7)) (Y := (Unit)))
private theorem fact553 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic105 _ _ _ Shared00.fact276 («conditional_rule.sum-has-isolated-point-clauses» (X := (sp7)) (Y := (Unit)))
private theorem fact554 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h1149 : Nonempty (sp7) := condition532
  have _h1150 : Nonempty Unit := condition414
  propLogic162 _ _ _ fact478 Shared00.fact278 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (sp7)) (Y := (Unit)))
private theorem fact555 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic6 _ _ fact554 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact556 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic193 _ _ _ _ _ _ _ _ _ _ fact531 Shared00.fact286 fact510 Shared00.fact267 fact516 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp7)) (Y := (Unit)))
private theorem fact557 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic6 _ _ fact555 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact558 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic135 _ _ _ fact518 («conditional_rule.sum-not-rigid-clauses» (X := (sp7)) (Y := (Unit)))
private theorem fact559 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) := TopologyByExample.PolishInterlace.not_orderable_point
private theorem fact560 : TopologyByExample.EmbeddableInRealLine (sp5) :=
  propLogic79 _ _ _ fact514 Shared00.fact264 («conditional_rule.sum-embeddable-in-real-line» (X := (sp7)) (Y := (Unit)))
private theorem fact561 : TopologyByExample.DimAtMostOneSpace (sp5) :=
  propLogic79 _ _ _ fact520 Shared00.fact272 («conditional_rule.sum-dim-at-most-one» (X := (sp7)) (Y := (Unit)))
private theorem fact562 : TopologyByExample.FiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact522 Shared00.fact273 («conditional_rule.sum-finite-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact563 : TopologyByExample.CountableDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact524 Shared00.fact270 («conditional_rule.sum-countable-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact564 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5) :=
  propLogic79 _ _ _ fact528 Shared00.fact290 («conditional_rule.sum-weakly-infinite-dimensional» (X := (sp7)) (Y := (Unit)))
private theorem fact565 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5) :=
  propLogic79 _ _ _ fact513 Shared00.fact268 («conditional_rule.sum-completely-metrizable» (X := (sp7)) (Y := (Unit)))
private theorem fact566 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic79 _ _ _ fact531 Shared00.fact286 («conditional_rule.sum-separable» (X := (sp7)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition567 : Nonempty TopologyByExample.CountableErdosStar.Space := by
  have h1175 : Nonempty TopologyByExample.CountableErdosStar.Space := ⟨TopologyByExample.CountableErdosStar.tip⟩
  exact h1175
private theorem fact568 : ¬(PreconnectedSpace (sp1)) :=
  have _h1176 : Nonempty TopologyByExample.CountableErdosStar.Space := condition567
  have _h1177 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic133 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact569 : ¬(TopologyByExample.PathPreconnectedSpace (sp1)) :=
  have _h1180 : Nonempty TopologyByExample.CountableErdosStar.Space := condition567
  have _h1181 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic133 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact570 : ¬(LocallyConnectedSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact82 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact571 : ¬(TopologyByExample.BiconnectedSpace (sp1)) :=
  propLogic6 _ _ fact568 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp1)))
private theorem fact572 : ¬(TopologyByExample.HasCountableDispersionSet (sp1)) :=
  propLogic83 _ _ _ fact147 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact573 : ¬(TopologyByExample.HasDispersionPoint (sp1)) :=
  propLogic5 _ _ fact572 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp1)))
private theorem fact574 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp1)) :=
  propLogic83 _ _ _ fact151 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact575 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact87 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact576 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact89 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact91 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact578 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact86 («conditional_rule.sum-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact579 : ¬(DiscreteTopology (sp1)) :=
  propLogic81 _ _ _ Shared02.fact75 («conditional_rule.sum-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact580 : ¬(TopologyByExample.PunctiformSpace (sp1)) :=
  propLogic83 _ _ _ fact167 («conditional_rule.sum-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact581 : ¬(ContractibleSpace (sp1)) :=
  propLogic6 _ _ fact569 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp1)))
private theorem fact582 : ¬(TopologyByExample.FixedPointProperty (sp1)) :=
  propLogic5 _ _ fact568 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp1)))
private theorem fact583 : ¬(CompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact59 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact584 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact81 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact585 : ¬(SigmaCompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact586 : TopologyByExample.NowhereLocallyCompactSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact84 fact117 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact587 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic82 _ _ _ Shared02.fact78 fact118 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact588 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h1220 : Nonempty TopologyByExample.CountableErdosStar.Space := condition567
  have _h1221 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition91
  propLogic162 _ _ _ Shared02.fact82 fact96 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact589 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact588 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact590 : SecondCountableTopology (sp1) :=
  propLogic79 _ _ _ Shared02.fact72 fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact591 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CountableErdosStar.Space) :=
  propLogic35 _ _ _ Shared02.fact63 Shared02.fact79 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact592 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic81 _ _ _ fact591 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact593 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic117 _ _ _ fact590 fact592 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact594 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact595 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic135 _ _ _ Shared02.fact85 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact596 : ¬(TopologyByExample.EmbeddableInRealLine (sp1)) :=
  propLogic81 _ _ _ Shared02.fact73 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h1240 : (SecondCountableTopology (sp1)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : SecondCountableTopology (sp1) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp1))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp1))
  have h1237 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic22 (TopologyByExample.EmbeddableInRealLine (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) (SecondCountableTopology (sp1)) fact590 fact596 h1240
  exact h1237
private theorem fact598 : ¬(TopologyByExample.DimAtMostOneSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact599 : ¬(TopologyByExample.FiniteDimensionalSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact56 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact600 : TopologyByExample.CountableDimensionalSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact70 fact132 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact601 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact90 fact138 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact602 : TopologicalSpace.IsCompletelyMetrizableSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact50 fact134 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact603 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic79 _ _ _ Shared02.fact71 fact123 («conditional_rule.sum-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
-- 0000000000000000010000000000000: sum(hilbert-cube, infinite-cage)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(PreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyConnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TotallySeparatedSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(DiscreteTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(ContractibleSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(CompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(LocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (SigmaCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(∃ o : LinearOrder ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), @OrderTopology ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)))) := ⟨fact2, fact3, fact5, fact6, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact7, fact16, fact17, fact20, fact22, fact24, fact25, fact34, fact35, fact36, fact41, fact42, fact43, fact45, fact44, fact46, fact47, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false fact2) (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact7) (dec_false fact16) (dec_false fact17) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) :=
  ⟨((ℕ → unitInterval) ⊕ (TopologyByExample.InfiniteCage)), inferInstance, ⟨fact50, fact52⟩, realises9⟩
-- 0000000000000000010100000000001: sum(infinite-broom, pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(PreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (SigmaCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum))) := ⟨fact55, fact56, fact57, fact58, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact59, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact79, fact80, fact81, fact83, fact82, fact84, fact85, fact86, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  Core.mk_realises 1074397184 (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact59) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_true fact74) (dec_false fact75) (dec_false fact76) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact82) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074397184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.InfiniteBroom) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact88, fact89⟩, realises54⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact92, fact93, fact97, fact98, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact99, fact108, fact109, fact110, fact113, fact115, fact116, fact119, fact120, fact121, fact124, fact125, fact126, fact129, fact128, fact130, fact131, fact133, fact139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false fact92) (dec_false fact93) (dec_true fact97) (dec_false fact98) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact99) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact113) (dec_false fact115) (dec_false fact116) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact129) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_true fact133) (dec_true fact139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact140, fact141⟩, realises58⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact143, fact144, fact145, fact146, fact149, fact152, fact154, fact156, fact163, fact165, fact166, fact168, fact148, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact181, fact185, fact184, fact186, fact187, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_false fact146) (dec_false fact149) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact163) (dec_false fact165) (dec_false fact166) (dec_false fact168) (dec_false fact148) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact181) (dec_false fact185) (dec_false fact184) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_true fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact190, fact191⟩, realises64⟩
-- 0000000000000000010000000000111: sum(plane, infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(PreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact194, fact195, fact196, fact197, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact198, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact219, fact220, fact221, fact223, fact222, fact224, fact225, fact226, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  Core.mk_realises 1879179264 (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact198) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact223) (dec_false fact222) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179264 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact228, fact229⟩, realises71⟩
-- 0000000000000000010000000001111: sum(product(cantor-set, comb-space), infinite-broom)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom))) := ⟨fact233, fact234, fact235, fact236, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact237, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact258, fact259, fact260, fact262, fact261, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)) = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  Core.mk_realises 2013396992 (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact237) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact262) (dec_false fact261) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013396992 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (TopologyByExample.InfiniteBroom)), inferInstance, ⟨fact267, fact268⟩, realises106⟩
-- 0000000000001000010000000001111: product(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(PreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) × (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (TopologyByExample.MetricFan)), @OrderTopology ((Circle) × (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) × (TopologyByExample.MetricFan))) := ⟨fact271, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact293, fact294, fact297, fact298, fact299, fact300, fact301, fact304, fact305, fact306, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((Circle) × (TopologyByExample.MetricFan)) = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  Core.mk_realises 2013401088 (dec_false fact271) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_true fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013401088 : Nat).testBit i.val) :=
  ⟨((Circle) × (TopologyByExample.MetricFan)), inferInstance, ⟨fact309, fact310⟩, realises108⟩
-- 0000000000001000010100000001111: sum(circle, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((Circle) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.MetricFan))) := ⟨fact311, fact312, fact313, fact314, fact317, fact316, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact333, fact334, fact335, fact336, fact337, fact340, fact339, fact341, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((Circle) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  Core.mk_realises 2013925376 (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact317) (dec_false fact316) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_true fact331) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact340) (dec_false fact339) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_true fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013925376 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact345, fact346⟩, realises133⟩
-- 0000011110011000010000000111111: product(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) := ⟨fact347, fact348, Shared02.fact332, fact349, fact350, Shared02.fact362, Shared02.fact358, fact353, Shared02.fact318, Shared02.fact348, Shared02.fact322, fact355, fact356, fact357, fact358, Shared02.fact279, Shared02.fact306, Shared02.fact293, Shared02.fact344, Shared02.fact329, fact360, fact361, Shared02.fact307, fact362, Shared02.fact346, fact364, fact365, Shared02.fact319, Shared02.fact323, Shared02.fact311, Shared02.fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.MetricFan)) = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  Core.mk_realises 2114066912 (dec_false fact347) (dec_false fact348) (dec_false Shared02.fact332) (dec_false fact349) (dec_false fact350) (dec_true Shared02.fact362) (dec_true Shared02.fact358) (dec_true fact353) (dec_true Shared02.fact318) (dec_false Shared02.fact348) (dec_false Shared02.fact322) (dec_true fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false Shared02.fact279) (dec_false Shared02.fact306) (dec_true Shared02.fact293) (dec_false Shared02.fact344) (dec_false Shared02.fact329) (dec_false fact360) (dec_false fact361) (dec_false Shared02.fact307) (dec_false fact362) (dec_false Shared02.fact346) (dec_true fact364) (dec_true fact365) (dec_true Shared02.fact319) (dec_true Shared02.fact323) (dec_true Shared02.fact311) (dec_true Shared02.fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114066912 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.MetricFan)), inferInstance, ⟨Shared02.fact287, Shared02.fact352⟩, realises160⟩
-- 0000011110011000010100000111111: sum(cantor-set, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan))) := ⟨fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact393, fact394, fact395, fact396, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  Core.mk_realises 2114591200 (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact393) (dec_true fact394) (dec_true fact395) (dec_true fact396) (dec_true fact397) (dec_true fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591200 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.MetricFan)), inferInstance, ⟨fact399, fact400⟩, realises167⟩
-- 0000011111011000010100000111111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(PreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyConnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.MetricFan)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallyDisconnectedSpace TopologyByExample.MetricFan) ∧ (TotallySeparatedSpace TopologyByExample.MetricFan) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.MetricFan) ∧ (¬(DiscreteTopology TopologyByExample.MetricFan)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.MetricFan) ∧ (¬(ContractibleSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (SigmaCompactSpace TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan)) ∧ (∃ o : LinearOrder TopologyByExample.MetricFan, @OrderTopology TopologyByExample.MetricFan _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.MetricFan) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.MetricFan) := ⟨Shared03.fact193, fact272, Shared03.fact211, fact404, fact402, Shared03.fact219, Shared03.fact218, fact352, Shared03.fact191, Shared03.fact187, Shared03.fact199, fact354, Shared03.fact207, fact405, Shared03.fact206, Shared03.fact186, Shared03.fact180, Shared03.fact216, Shared03.fact212, Shared03.fact208, fact406, fact407, fact408, fact409, Shared03.fact214, Shared03.fact210, Shared03.fact204, Shared03.fact198, Shared03.fact205, Shared03.fact194, Shared03.fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  Core.mk_realises 2114591712 (dec_false Shared03.fact193) (dec_false fact272) (dec_false Shared03.fact211) (dec_false fact404) (dec_false fact402) (dec_true Shared03.fact219) (dec_true Shared03.fact218) (dec_true fact352) (dec_true Shared03.fact191) (dec_true Shared03.fact187) (dec_false Shared03.fact199) (dec_true fact354) (dec_true Shared03.fact207) (dec_false fact405) (dec_false Shared03.fact206) (dec_false Shared03.fact186) (dec_false Shared03.fact180) (dec_true Shared03.fact216) (dec_false Shared03.fact212) (dec_true Shared03.fact208) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false Shared03.fact214) (dec_true Shared03.fact210) (dec_true Shared03.fact204) (dec_true Shared03.fact198) (dec_true Shared03.fact205) (dec_true Shared03.fact194) (dec_true Shared03.fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114591712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, ⟨Shared03.fact189, Shared03.fact215⟩, realises168⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨fact410, fact412, Shared00.fact278, fact413, fact415, fact416, Shared00.fact289, fact419, fact417, Shared00.fact284, Shared00.fact267, Shared00.fact283, Shared00.fact274, fact411, Shared00.fact263, Shared00.fact265, Shared00.fact277, Shared00.fact287, Shared00.fact281, Shared00.fact276, fact422, fact421, Shared00.fact269, fact420, Shared00.fact282, fact423, Shared00.fact264, Shared00.fact272, Shared00.fact273, Shared00.fact270, Shared00.fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true fact410) (dec_true fact412) (dec_true Shared00.fact278) (dec_true fact413) (dec_true fact415) (dec_true fact416) (dec_true Shared00.fact289) (dec_true fact419) (dec_true fact417) (dec_true Shared00.fact284) (dec_true Shared00.fact267) (dec_true Shared00.fact283) (dec_true Shared00.fact274) (dec_true fact411) (dec_true Shared00.fact263) (dec_true Shared00.fact265) (dec_true Shared00.fact277) (dec_true Shared00.fact287) (dec_false Shared00.fact281) (dec_true Shared00.fact276) (dec_true fact422) (dec_true fact421) (dec_true Shared00.fact269) (dec_true fact420) (dec_true Shared00.fact282) (dec_true fact423) (dec_true Shared00.fact264) (dec_true Shared00.fact272) (dec_true Shared00.fact273) (dec_true Shared00.fact270) (dec_true Shared00.fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨Shared00.fact268, Shared00.fact286⟩, realises190⟩
-- 0000000000001000110100100011111: sum(real-line, sum(cantor-set, one-point-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (¬(PreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(LocallyConnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(CompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (LocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (SigmaCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), @OrderTopology ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit)))) := ⟨fact425, fact426, fact428, fact429, fact433, fact432, fact434, fact435, fact436, fact437, fact438, fact439, fact441, fact442, fact443, fact444, fact446, fact448, fact449, fact451, fact452, fact453, fact455, fact456, fact457, fact459, fact461, fact463, fact465, fact467, fact469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))) = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  Core.mk_realises 2085294080 (dec_false fact425) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact433) (dec_false fact432) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact446) (dec_true fact448) (dec_false fact449) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact459) (dec_true fact461) (dec_true fact463) (dec_true fact465) (dec_true fact467) (dec_true fact469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2085294080 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ ((ℕ → Bool) ⊕ (Unit))), inferInstance, ⟨fact471, fact473⟩, realises215⟩
-- 0000000000001000000000000011111: interlaced-intervals-plus-baire
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (¬(PreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) := ⟨fact476, fact477, fact478, fact479, fact489, fact488, fact490, fact492, fact495, fact496, fact497, fact499, fact501, fact502, fact503, fact504, fact505, fact506, fact508, fact510, fact511, fact512, fact516, fact517, fact518, fact515, fact514, fact520, fact522, fact524, fact528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  Core.mk_realises 2080378880 (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact489) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact499) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact508) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact515) (dec_true fact514) (dec_true fact520) (dec_true fact522) (dec_true fact524) (dec_true fact528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), inferInstance, ⟨fact513, fact531⟩, realises228⟩
-- 0000000000001000000100000011111: interlaced-intervals-plus-baire-and-point
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(PreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(DiscreteTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(ContractibleSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(CompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), @OrderTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit)) := ⟨fact533, fact534, fact535, fact536, fact539, fact538, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  Core.mk_realises 2080903168 (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact539) (dec_false fact538) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_true fact562) (dec_true fact563) (dec_true fact564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080903168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), inferInstance, ⟨fact565, fact566⟩, realises229⟩
-- 0000000000000000001000000000011: sum(countable-dimensional-erdos-star, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨fact568, fact569, fact570, fact571, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact572, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact593, fact594, fact595, fact597, fact596, fact598, fact599, fact600, fact601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610874880 : Nat).testBit i.val) :=
  Core.mk_realises 1610874880 (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact572) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact597) (dec_false fact596) (dec_false fact598) (dec_false fact599) (dec_true fact600) (dec_true fact601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610874880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨fact602, fact603⟩, realises237⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
